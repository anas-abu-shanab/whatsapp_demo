import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp_demo/feature/core/app_widget.dart';
import 'package:whatsapp_demo/util/shared_pref_helper.dart';

import 'feature/view_model/Auth/signin_view_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await SharedPrefHelper.init();
  runApp(AppWidget());
}

class BindingsController extends Bindings {
  @override
  void dependencies() {
    Get.put(SigninViewModel());
  }

}
