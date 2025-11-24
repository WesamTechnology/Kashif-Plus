import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:permission_handler/permission_handler.dart';

class ContactsService {
  /// Requests permission to access contacts.
  /// Returns true if granted, false otherwise.
  Future<bool> requestPermission() async {
    // Check current status
    var status = await Permission.contacts.status;

    if (status.isGranted) {
      return true;
    }

    if (status.isPermanentlyDenied) {
      // Cannot request again, must open settings (handled by UI)
      return false;
    }

    // Request permission
    status = await Permission.contacts.request();

    // If still not granted, try FlutterContacts as fallback (sometimes needed for specific vendors)
    if (!status.isGranted) {
      return await FlutterContacts.requestPermission(readonly: true);
    }

    return status.isGranted;
  }

  /// Reads all contacts from the device.
  /// Returns a list of [Contact] objects with properties (name, phones).
  Future<List<Contact>> readContacts() async {
    if (await Permission.contacts.isGranted ||
        await FlutterContacts.requestPermission(readonly: true)) {
      return await FlutterContacts.getContacts(
        withProperties: true,
        withPhoto: false,
      );
    }
    return [];
  }
}
