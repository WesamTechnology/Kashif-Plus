import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import '../services/contacts_service.dart';

class PermissionsController extends GetxController {
  final ContactsService _contactsService = Get.find<ContactsService>();

  final RxBool isGranted = false.obs;

  @override
  void onInit() {
    super.onInit();
    checkPermission();
  }

  Future<void> checkPermission() async {
    final status = await Permission.contacts.status;
    isGranted.value = status.isGranted;
  }

  Future<bool> requestPermission() async {
    final granted = await _contactsService.requestPermission();
    isGranted.value = granted;
    return granted;
  }
}
