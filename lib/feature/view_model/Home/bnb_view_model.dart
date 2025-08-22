import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp_demo/feature/models/user_model.dart';
import 'package:whatsapp_demo/feature/view/Auth/WelcomeScreen/welcome_screen.dart';
import 'package:whatsapp_demo/util/shared_pref_helper.dart';

import '../../../network/Firebase/Fcm/fcm_service.dart';
import '../../../network/Firebase/Firestore/firestore_service.dart';
import '../../../util/app_strings.dart';
import '../../models/bnb_model.dart';
import '../../view/Home/ChatListScreen/chat_list_screen.dart';
import '../../view/Home/ContactListScreen/contact_list_screen.dart';

class BnbViewModel extends GetxController{

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    updateFcm();
  }

  final FCMService _fcmService = FCMService();
  final FirestoreService _firestoreService = FirestoreService();

  updateFcm() async {
    try {
      UserModel user = SharedPrefHelper.getUserData();
      String fcm = await _fcmService.getToken() ?? '';
      user.updateFcmToken(fcm);
      log("fcm : $fcm");
      log("user : ${user.toMap()}");

      await _firestoreService.updateUser(user.uid, user.toMap());
    } on Exception catch (e) {
      log("updateFcm e : $e");
      // TODO
    }
  }

  int selectedBNBIndex = 0;

  List<BNBModel> screens = [
    BNBModel(
      title: AppStrings.chats,
      selectedIcon: Icons.chat,
      unSelectedIcon: Icons.chat_outlined,
      screen: ChatListScreen(),
    ),
    BNBModel(
      title: AppStrings.updates,
      selectedIcon: Icons.add_box_rounded,
      unSelectedIcon: Icons.add_box_outlined,
      screen: Container(child: Center(),),
    ),
    BNBModel(
      title: AppStrings.social,
      selectedIcon: Icons.person_pin_rounded,
      unSelectedIcon: Icons.person_pin_outlined,
      screen: ContactListScreen(),
    ),
    BNBModel(
      title: AppStrings.calls,
      selectedIcon: Icons.call,
      unSelectedIcon: Icons.call_outlined,
      screen: Container(child: Center(),),
    ),
  ];

  changeSelectedIndex(int index) {
    selectedBNBIndex = index;
    update();
  }

  logout() async {
    await SharedPrefHelper.logout();
    Get.offAll(()=>WelcomeScreen());
  }
}