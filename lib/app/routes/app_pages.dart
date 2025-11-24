import 'package:get/get.dart';
import '../ui/screens/splash_screen.dart';
import '../ui/screens/onboarding_screen.dart';
import '../ui/screens/permissions_screen.dart';
import '../ui/screens/upload_contacts_screen.dart';
import '../ui/screens/home_screen.dart';
import '../ui/screens/settings_screen.dart';
import '../ui/screens/monitor_number_screen.dart';
import '../controllers/contacts_controller.dart';
import '../controllers/permissions_controller.dart';
import '../controllers/search_controller.dart';
import '../controllers/settings_controller.dart';

part 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(name: Routes.SPLASH, page: () => SplashScreen()),
    GetPage(name: Routes.ONBOARDING, page: () => OnboardingScreen()),
    GetPage(
      name: Routes.PERMISSIONS,
      page: () => PermissionsScreen(),
      binding: BindingsBuilder(() {
        Get.put(PermissionsController());
      }),
    ),
    GetPage(
      name: Routes.UPLOAD,
      page: () => UploadContactsScreen(),
      binding: BindingsBuilder(() {
        Get.put(ContactsController());
      }),
    ),
    GetPage(
      name: Routes.HOME,
      page: () => HomeScreen(),
      binding: BindingsBuilder(() {
        Get.put(AppSearchController());
        Get.put(SettingsController());
      }),
    ),
    GetPage(name: Routes.SETTINGS, page: () => SettingsScreen()),
    GetPage(name: Routes.MONITOR, page: () => const MonitorNumberScreen()),
  ];
}
