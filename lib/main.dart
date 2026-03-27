import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task11/services/firebase_service.dart';
import 'package:task11/services/notification_srvice.dart';

import 'services/route_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await Get.putAsync(() async => FirebaseService()..init());
  await Get.putAsync(() async => NotificationService()..init());

  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Task 11',
      debugShowCheckedModeBanner: false,
      initialRoute: RouteHelper.getHome(),
      getPages: RouteHelper.routes,
    );
  }
}
