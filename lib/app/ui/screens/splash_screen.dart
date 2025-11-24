import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../services/firebase_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    final firebaseService = Get.find<FirebaseService>();

    try {
      // Run initialization tasks in parallel with the minimum splash delay
      // Add a timeout to prevent hanging indefinitely
      final results =
          await Future.wait([
            Future.delayed(const Duration(seconds: 3)), // Minimum splash time
            firebaseService.signInAnonymously(),
            SharedPreferences.getInstance(),
          ]).timeout(
            const Duration(seconds: 6),
            onTimeout: () {
              // If timeout occurs, return a list with nulls/defaults to proceed
              return [null, null, null];
            },
          );

      // Check results
      // Results[2] is SharedPreferences
      bool hasUploaded = false;
      if (results[2] != null) {
        final prefs = results[2] as SharedPreferences;
        hasUploaded = prefs.getBool('hasUploadedContacts') ?? false;
      }

      if (hasUploaded) {
        Get.offNamed('/home');
      } else {
        Get.offNamed('/onboarding');
      }
    } catch (e) {
      // Fallback in case of any error
      print("Splash init error: $e");
      Get.offNamed('/onboarding');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/phone_number.png',
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              'app_title'.tr,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 50),
            LoadingAnimationWidget.staggeredDotsWave(
              color: Colors.white,
              size: 40,
            ),
          ],
        ),
      ),
    );
  }
}
