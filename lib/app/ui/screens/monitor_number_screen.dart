import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../services/firebase_service.dart';
import '../../services/background_service.dart';
import '../utils/ui_utils.dart';

class MonitorNumberController extends GetxController {
  final FirebaseService _firebaseService = Get.find<FirebaseService>();
  final TextEditingController phoneController = TextEditingController();
  final RxBool isChecking = false.obs;
  final RxString monitoredNumber = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadMonitoredNumber();
  }

  Future<void> _loadMonitoredNumber() async {
    final prefs = await SharedPreferences.getInstance();
    monitoredNumber.value = prefs.getString('monitored_number') ?? '';
  }

  Future<void> startMonitoring() async {
    final phone = phoneController.text.trim();
    if (phone.isEmpty) {
      UiUtils.showCustomDialog(
        title: 'error_generic'.trParams({'error': ''}).replaceAll(': ', ''),
        message: 'error_empty_phone'.tr,
        confirmText: 'confirm'.tr,
        onConfirm: () => Get.back(),
        icon: Icons.error_outline,
        confirmColor: Colors.red,
      );
      return;
    }

    isChecking.value = true;
    try {
      // 1. Save locally
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('monitored_number', phone);
      monitoredNumber.value = phone;

      // 2. Register Background Task
      await BackgroundService.registerPeriodicTask();

      // 3. Check immediately
      await checkNumber(phone);

      // Clear input
      phoneController.clear();
    } catch (e) {
      UiUtils.showCustomDialog(
        title: 'error_generic'.trParams({'error': ''}).replaceAll(': ', ''),
        message: 'error_generic'.trParams({'error': e.toString()}),
        confirmText: 'confirm'.tr,
        onConfirm: () => Get.back(),
        icon: Icons.error_outline,
        confirmColor: Colors.red,
      );
    } finally {
      isChecking.value = false;
    }
  }

  Future<void> checkNumber(String phone) async {
    // Normalize and search
    // We use the same search logic as the main search
    final result = await _firebaseService.searchByPhone(phone);

    if (result != null) {
      // Number found!
      UiUtils.showCustomDialog(
        title: 'monitor_alert_title'.tr,
        message: 'monitor_alert_msg'.trParams({
          'phone': phone,
          'name': result['name_sample'] ?? 'Unknown',
          'sources': (result['sources_count'] ?? 1).toString(),
        }),
        confirmText: 'confirm'.tr,
        onConfirm: () => Get.back(),
        icon: Icons.warning_amber_rounded,
        confirmColor: Colors.orange,
      );
    } else {
      UiUtils.showCustomDialog(
        title: 'monitor_safe_title'.tr,
        message: 'monitor_safe_msg'.trParams({'phone': phone}),
        confirmText: 'confirm'.tr,
        onConfirm: () => Get.back(),
        icon: Icons.check_circle_outline,
        confirmColor: Colors.green,
      );
    }
  }

  Future<void> stopMonitoring() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('monitored_number');
    monitoredNumber.value = '';

    // Cancel Background Task
    await BackgroundService.cancelTask();

    UiUtils.showCustomDialog(
      title: 'monitor_stopped_title'.tr,
      message: 'monitor_stopped_msg'.tr,
      confirmText: 'confirm'.tr,
      onConfirm: () => Get.back(),
      icon: Icons.info_outline,
    );
  }
}

class MonitorNumberScreen extends StatelessWidget {
  const MonitorNumberScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MonitorNumberController());

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text('monitor_number'.tr),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.notifications_active_outlined,
                    size: 60,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "monitor_title".tr,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "monitor_desc".tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Current Status Card
                  Obx(() {
                    if (controller.monitoredNumber.value.isNotEmpty) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 24),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Text(
                              "currently_monitoring".tr,
                              style: const TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              controller.monitoredNumber.value,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                OutlinedButton.icon(
                                  onPressed: () => controller.checkNumber(
                                    controller.monitoredNumber.value,
                                  ),
                                  icon: const Icon(Icons.refresh),
                                  label: Text("check_now".tr),
                                ),
                                const SizedBox(width: 12),
                                OutlinedButton.icon(
                                  onPressed: controller.stopMonitoring,
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                  ),
                                  label: Text(
                                    "stop".tr,
                                    style: const TextStyle(color: Colors.red),
                                  ),
                                  style: OutlinedButton.styleFrom(
                                    side: const BorderSide(color: Colors.red),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  }),

                  // Input Card
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "enter_phone".tr,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: controller.phoneController,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            hintText: "e.g. 771234567",
                            filled: true,
                            fillColor: Colors.grey[50],
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            prefixIcon: const Icon(Icons.phone),
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: Obx(
                            () => ElevatedButton(
                              onPressed: controller.isChecking.value
                                  ? null
                                  : controller.startMonitoring,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(context).primaryColor,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: controller.isChecking.value
                                  ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : Text(
                                      "start_monitoring".tr,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
