import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/firebase_service.dart';
import '../services/hashing_service.dart';

class AppSearchController extends GetxController {
  final FirebaseService _firebaseService = Get.find<FirebaseService>();

  final TextEditingController searchInputController = TextEditingController();
  final RxBool isSearching = false.obs;
  final RxList<Map<String, dynamic>> searchResults =
      <Map<String, dynamic>>[].obs;
  final RxBool hasSearched = false.obs;

  // Toggle between number search and name search
  final RxBool isNameSearch = false.obs;

  void toggleSearchMode() {
    isNameSearch.toggle();
    searchResults.clear();
    hasSearched.value = false;
    searchInputController.clear();
  }

  Future<void> search() async {
    final query = searchInputController.text.trim();
    if (query.isEmpty) return;

    isSearching.value = true;
    hasSearched.value = true;
    searchResults.clear();

    try {
      if (isNameSearch.value) {
        final results = await _firebaseService.searchByName(query);
        searchResults.assignAll(results);
      } else {
        // Phone search
        // Normalize locally to show user what we are searching for (optional)
        // final normalized = HashingService.normalizeNumber(query);

        final result = await _firebaseService.searchByPhone(query);
        if (result != null) {
          searchResults.add(result);
        }
      }
    } catch (e) {
      print("Search error: $e");
    } finally {
      isSearching.value = false;
    }
  }
}
