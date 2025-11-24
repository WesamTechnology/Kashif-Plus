import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsController extends GetxController {
  final RxBool isDarkMode = false.obs;
  final RxString currentLanguage = 'ar'.obs;

  @override
  void onInit() {
    super.onInit();
    loadSettings();
  }

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    isDarkMode.value = prefs.getBool('isDarkMode') ?? false;
    currentLanguage.value = prefs.getString('language') ?? 'ar';

    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
    Get.updateLocale(Locale(currentLanguage.value));
  }

  Future<void> toggleTheme() async {
    isDarkMode.toggle();
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', isDarkMode.value);
  }

  Future<void> changeLanguage(String langCode) async {
    currentLanguage.value = langCode;
    Get.updateLocale(Locale(langCode));

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', langCode);
  }
}
