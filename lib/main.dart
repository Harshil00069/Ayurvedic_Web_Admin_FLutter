import 'package:adminweb/common_controller/custom_controller.dart';
import 'package:adminweb/config/globals.dart';
import 'package:adminweb/utils/app_prefs_manager.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:get/get.dart';

import 'config/app_pages.dart';
import 'screens/authentication/Login/screen/login_screen.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'screens/splesh_screen.dart';

Future<void> main() async {
  Get.put(
  CommonController(),
  permanent: true
  );

  await SharedPref.init();

  runApp(const MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(debugShowCheckedModeBanner: false,
      navigatorKey: Globals.navigatorKey,
      scrollBehavior: MyCustomScrollBehavior(),
      title: 'Admin Panel',
      getPages: AppPages.pages,
      // initialRoute: AppRoutes.loginScreen,
      home: SplashScreen(),
      supportedLocales: const [
        // List all locales your app (and Quill) supports
        Locale('en', 'US'),
        Locale('es', 'ES'),
        // Add more locales here...
      ],
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        FlutterQuillLocalizations.delegate,
      ],
    );
  }
}


class MyCustomScrollBehavior extends MaterialScrollBehavior {
  // Override behavior methods and getters like dragDevices
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
  };
}
