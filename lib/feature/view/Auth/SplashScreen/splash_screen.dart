// ignore_for_file: must_be_immutable

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp_demo/feature/view/Auth/CompleteProfileScreen/complete_profile_screen.dart';
import 'package:whatsapp_demo/feature/view/Auth/WelcomeScreen/welcome_screen.dart';
import 'package:whatsapp_demo/feature/view/Home/BNBScreen/binding/bnb_binding.dart';
import 'package:whatsapp_demo/feature/view/Home/ChatListScreen/chat_list_screen.dart';
import 'package:whatsapp_demo/feature/view_model/Home/bnb_view_model.dart';
import 'package:whatsapp_demo/util/app_strings.dart';
import 'package:whatsapp_demo/util/app_style.dart';
import 'package:whatsapp_demo/util/managers/font_manager.dart';

import '../../../../util/app_color.dart';
import '../../../../util/app_dimen.dart';
import '../../../../util/managers/assets_manager.dart';
import '../../../../util/shared_pref_helper.dart';
import '../../Home/BNBScreen/bnb_screen.dart';
import '../CompleteProfileScreen/binding/complete_profile_binding.dart';

class SplashScreen extends StatelessWidget
{
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context)
  {

    redirect();
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(width: double.infinity,),
              Image.asset(
                AppMedia.outline_app_logo,
                color: AppColors.secondaryColor,
                width: AppDimen.w170,
              ),

            ],
          ),
          Positioned(
            bottom: AppDimen.h150,
            child: Text(AppStrings.from, style: fromTextStyle(),
            ),
          ),
          Positioned(
            bottom: AppDimen.h60,
            child: Image.asset(
              AppMedia.meta_logo,
              color: AppColors.secondaryColor,
              width: AppDimen.w190,
            ),
            ),
        ],
      ),
    );
  }

  redirect() async {
    String token = SharedPrefHelper.getUid() ?? '';
    String name = SharedPrefHelper.getName() ?? '';
    Future.delayed(Duration(seconds: 3)).then((value) async {
      if(token == '' || token.isEmpty){
        Get.offAll(() => const WelcomeScreen());
      }else{
        if(name == '' || name.isEmpty){
          Get.offAll(() => const CompleteProfileScreen(), binding: CompleteProfileBinding());
        }else{
          Get.offAll(() => const BnbScreen() , binding: BnbBinding());
        }
      }
    });
  }
}
