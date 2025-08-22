// ignore_for_file: unused_field
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:whatsapp_demo/feature/view/Auth/SplashScreen/splash_screen.dart';

import '../../main.dart';
import '../../util/app_color.dart';
import '../../util/app_shaerd_data.dart';
import '../../util/app_strings.dart';
import '../../util/managers/theme_manager.dart';
import '../view/Home/ChatRoom/chat_room.dart';

class AppWidget extends StatefulWidget {
  const AppWidget({super.key});

  @override
  State<AppWidget> createState() => _AppWidgetState();
}

class _AppWidgetState extends State<AppWidget> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: AppColors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.dark,
      //or set color with: Color(0xFF0000FF)
    ));
    return DismissKeyboard(
      child: ScreenUtilInit(
        designSize: const Size(744, 1133),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return GetMaterialApp(
            navigatorKey: Get.key /*navigatorKey*/,
            debugShowCheckedModeBanner: false,
            enableLog: true,
            defaultTransition: Transition.native,
            initialBinding: BindingsController(),
            title: AppStrings.appTitle,
            locale: const Locale('ar', 'SA'),
            fallbackLocale: const Locale('ar', 'SA'),
            theme: getApplicationTheme(context),
            home: child,
          );
        },
        child: SplashScreen(),
        // child: SplashScreen(),
      ),
    );
  }
}




