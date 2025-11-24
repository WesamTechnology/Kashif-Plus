import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app/routes/app_pages.dart';
import 'app/localization/messages.dart';
import 'app/services/contacts_service.dart';
import 'app/services/firebase_service.dart';
import 'app/controllers/settings_controller.dart';
import 'app/services/background_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  try {
    await Firebase.initializeApp();
    debugPrint(
      "Connected to Firebase Project ID: ${Firebase.app().options.projectId}",
    );
  } catch (e) {
    debugPrint("Firebase initialization failed: $e");
  }

  // Initialize Services
  Get.put(ContactsService());
  Get.put(FirebaseService());
  await BackgroundService.initialize();

  // Initialize Settings Controller early for Theme/Locale
  Get.put(SettingsController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Retrieve controller to observe theme/locale changes
    final SettingsController settings = Get.find();

    return Obx(
      () => GetMaterialApp(
        title: 'Number Identifier',
        debugShowCheckedModeBanner: false,

        // Localization
        translations: Messages(),
        locale: Locale(settings.currentLanguage.value),
        fallbackLocale: const Locale('en'),

        // Theme
        theme: ThemeData.light(useMaterial3: true).copyWith(
          textTheme: GoogleFonts.cairoTextTheme(ThemeData.light().textTheme),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF1A73E8), // Professional Blue
            brightness: Brightness.light,
          ),
          scaffoldBackgroundColor: const Color(
            0xFFF8F9FA,
          ), // Off-white background
          appBarTheme: const AppBarTheme(
            centerTitle: true,
            elevation: 0,
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.black87,
          ),
        ),
        darkTheme: ThemeData.dark(useMaterial3: true).copyWith(
          textTheme: GoogleFonts.cairoTextTheme(
            ThemeData.dark().textTheme,
          ).apply(bodyColor: Colors.grey, displayColor: Colors.white),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF1A73E8),
            brightness: Brightness.dark,
            surface: const Color(0xFF1E1E1E), // Dark card color
            onSurface: Colors.white,
          ),
          scaffoldBackgroundColor: const Color(0xFF121212),
          cardColor: const Color(0xFF1E1E1E),
          appBarTheme: const AppBarTheme(
            centerTitle: true,
            elevation: 0,
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
          ),
        ),
        themeMode: settings.isDarkMode.value ? ThemeMode.dark : ThemeMode.light,

        // Routing
        initialRoute: AppPages.INITIAL,
        getPages: AppPages.routes,
      ),
    );
  }
}
