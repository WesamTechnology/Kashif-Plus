import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'hashing_service.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  FirebaseService() {
    // Enable offline persistence explicitly (usually enabled by default on mobile)
    _firestore.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );
  }

  /// Signs in the user anonymously.
  Future<User?> signInAnonymously() async {
    try {
      final userCredential = await _auth.signInAnonymously();
      return userCredential.user;
    } catch (e) {
      print("Error signing in anonymously: $e");
      return null;
    }
  }

  /// Uploads a list of contacts to Firestore using a batch write.
  Future<void> uploadHashedContacts(List<Contact> contacts) async {
    if (_auth.currentUser == null) {
      print("Error: User is not signed in. Cannot upload contacts.");
      // Try to sign in again if not signed in
      await signInAnonymously();
      if (_auth.currentUser == null) {
        print("Error: Failed to sign in. Aborting upload.");
        return;
      }
    }

    print("Uploading contacts as User UID: ${_auth.currentUser?.uid}");

    // Initialize the first batch
    WriteBatch batch = _firestore.batch();
    final collection = _firestore.collection('hashed_contacts');

    int operationCount = 0;
    int totalUploaded = 0;

    // Track unique contacts in this batch to prevent duplicates
    // Key format: "searchKey" (Number only)
    final Set<String> processedContacts = {};

    for (var contact in contacts) {
      if (contact.phones.isEmpty) continue;

      for (var phone in contact.phones) {
        final normalized = HashingService.normalizeNumber(phone.number);
        if (normalized.length < 3) continue;

        final searchKey = HashingService.extractSearchKey(normalized);

        // Create a unique key for this contact entry (Number ONLY)
        // We ignore the name to ensure we only upload the number ONCE per device
        final uniqueKey = searchKey;

        // If we have already processed this exact number in this session, skip it
        if (processedContacts.contains(uniqueKey)) {
          continue;
        }
        processedContacts.add(uniqueKey);

        // Use the stripped number (searchKey) for hashing to ensure duplicates are merged
        final hash = HashingService.hashNumber(searchKey);
        final docRef = collection.doc(hash);

        batch.set(docRef, {
          'name_sample': contact.displayName,
          'phone_number': searchKey, // Store the stripped number
          'search_key': searchKey, // Store the flexible search key
          'sources_count': FieldValue.increment(1),
          'updated_at': FieldValue.serverTimestamp(),
          'created_at': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));

        operationCount++;
        totalUploaded++;

        // If batch limit reached, commit and start a new one
        if (operationCount >= 450) {
          try {
            await batch.commit();
            print("Batch of $operationCount committed successfully.");
          } catch (e) {
            print("Error committing batch: $e");
            rethrow;
          }
          // Reset for next batch
          operationCount = 0;
          batch = _firestore.batch();
        }
      }
    }

    // Commit any remaining operations
    if (operationCount > 0) {
      try {
        await batch.commit();
        print("Final batch of $operationCount committed successfully.");
      } catch (e) {
        print("Error committing final batch: $e");
        rethrow;
      }
    }

    print("Total contacts processed: $totalUploaded");
  }

  /// Searches for a contact by phone number (flexible matching).
  Future<Map<String, dynamic>?> searchByPhone(String phone) async {
    try {
      // Extract the canonical search key (stripped of country code)
      final searchKey = HashingService.extractSearchKey(phone);

      final query = await _firestore
          .collection('hashed_contacts')
          .where('search_key', isEqualTo: searchKey)
          .limit(1)
          .get();

      if (query.docs.isNotEmpty) {
        return query.docs.first.data();
      }
      return null;
    } catch (e) {
      print("Error searching by phone: $e");
      return null;
    }
  }

  /// Searches for a contact by hash (Direct ID lookup - kept for reference).
  Future<Map<String, dynamic>?> searchByHash(String hash) async {
    try {
      final doc = await _firestore
          .collection('hashed_contacts')
          .doc(hash)
          .get();
      if (doc.exists) {
        return doc.data();
      }
      return null;
    } catch (e) {
      print("Error searching: $e");
      return null;
    }
  }

  Future<List<Map<String, dynamic>>> searchByName(String name) async {
    try {
      final query = await _firestore
          .collection('hashed_contacts')
          .where('name_sample', isGreaterThanOrEqualTo: name)
          .where('name_sample', isLessThan: name + 'z')
          .limit(10)
          .get();

      return query.docs.map((d) => d.data()).toList();
    } catch (e) {
      print("Error searching by name: $e");
      return [];
    }
  }
}
