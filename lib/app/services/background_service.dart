import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';

const String taskName = "monitorNumberTask";

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    if (task == taskName) {
      try {
        // 1. Initialize Firebase
        await Firebase.initializeApp();

        // 2. Get Monitored Number
        final prefs = await SharedPreferences.getInstance();
        final monitoredNumber = prefs.getString('monitored_number');

        if (monitoredNumber == null || monitoredNumber.isEmpty) {
          return Future.value(true);
        }

        // 3. Check Database

        // Hash the number (using the same logic as FirebaseService)
        String searchKey = monitoredNumber;
        if (searchKey.startsWith('967')) searchKey = searchKey.substring(3);
        if (searchKey.startsWith('966')) searchKey = searchKey.substring(3);
        if (searchKey.startsWith('0')) searchKey = searchKey.substring(1);

        final bytes = utf8.encode(searchKey);
        final digest = sha256.convert(bytes);
        final hashedPhone = digest.toString();

        final docSnapshot = await FirebaseFirestore.instance
            .collection('phone_numbers')
            .doc(hashedPhone)
            .get();

        if (docSnapshot.exists) {
          // 4. Send Notification
          final data = docSnapshot.data();
          final name = data?['name_sample'] ?? 'Unknown';
          final sources = data?['sources_count'] ?? 1;

          await _showNotification(monitoredNumber, name, sources);
        }
      } catch (e) {
        print("Background Task Error: $e");
        return Future.value(false);
      }
    }
    return Future.value(true);
  });
}

Future<void> _showNotification(String phone, String name, int sources) async {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@mipmap/launcher_icon');

  const InitializationSettings initializationSettings = InitializationSettings(
    android: initializationSettingsAndroid,
  );

  await flutterLocalNotificationsPlugin.initialize(initializationSettings);

  const AndroidNotificationDetails androidPlatformChannelSpecifics =
      AndroidNotificationDetails(
        'monitor_channel',
        'Monitor Notifications',
        channelDescription: 'Notifications for monitored numbers',
        importance: Importance.max,
        priority: Priority.high,
      );

  const NotificationDetails platformChannelSpecifics = NotificationDetails(
    android: androidPlatformChannelSpecifics,
  );

  await flutterLocalNotificationsPlugin.show(
    0,
    'Alert! Number Found',
    'Your number $phone was found!\nName: $name\nSources: $sources',
    platformChannelSpecifics,
  );
}

class BackgroundService {
  static Future<void> initialize() async {
    await Workmanager().initialize(
      callbackDispatcher,
      isInDebugMode: false, // Set to true for testing
    );
  }

  static Future<void> registerPeriodicTask() async {
    await Workmanager().registerPeriodicTask(
      "1",
      taskName,
      frequency: const Duration(minutes: 15),
      constraints: Constraints(networkType: NetworkType.connected),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.replace,
    );
  }

  static Future<void> cancelTask() async {
    await Workmanager().cancelAll();
  }
}
