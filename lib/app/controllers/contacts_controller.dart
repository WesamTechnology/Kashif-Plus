import 'package:get/get.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import '../services/contacts_service.dart';
import '../services/firebase_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ContactsController extends GetxController {
  final ContactsService _contactsService = Get.find<ContactsService>();
  final FirebaseService _firebaseService = Get.find<FirebaseService>();

  final RxList<Contact> contacts = <Contact>[].obs;
  final RxBool isLoading = false.obs;
  final RxDouble uploadProgress = 0.0.obs;
  final RxBool isUploading = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Optionally load contacts on init if permission granted
  }

  Future<void> loadContacts() async {
    isLoading.value = true;
    try {
      contacts.value = await _contactsService.readContacts();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> uploadContacts() async {
    if (contacts.isEmpty) await loadContacts();

    if (contacts.isEmpty) return;

    isUploading.value = true;
    try {
      await _firebaseService.uploadHashedContacts(contacts);

      // Save state that contacts have been uploaded
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('hasUploadedContacts', true);

      Get.snackbar("Success", "Contacts uploaded successfully");
      Get.offAllNamed('/home');
    } catch (e) {
      String errorMessage = "Failed to upload contacts";
      if (e.toString().contains("CONFIGURATION_NOT_FOUND")) {
        errorMessage =
            "Authentication is disabled in Firebase Console.\nPlease enable 'Anonymous' sign-in in Authentication > Sign-in method.";
        Get.defaultDialog(
          title: "Configuration Error",
          middleText: errorMessage,
          textConfirm: "OK",
          onConfirm: () => Get.back(),
        );
      } else {
        Get.snackbar("Error", "$errorMessage: $e");
      }
    } finally {
      isUploading.value = false;
    }
  }
}
