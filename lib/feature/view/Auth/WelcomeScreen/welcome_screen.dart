import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp_demo/feature/view/Auth/SigninScreen/binding/signIn_binding.dart';
import 'package:whatsapp_demo/feature/view/Auth/SigninScreen/signin_screen.dart';
import 'package:whatsapp_demo/util/app_strings.dart';
import 'package:whatsapp_demo/util/managers/font_manager.dart';

import '../../../../util/app_color.dart';
import '../../../../util/app_dimen.dart';
import '../../../../util/app_style.dart';
import '../../../../util/managers/assets_manager.dart';
import '../../AppWidgets/custom_button.dart';

class WelcomeScreen extends StatelessWidget
{
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppDimen.w20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(width: double.infinity,),
            CircleAvatar(
              radius: AppDimen.r300,
              backgroundColor: AppColors.whiteColor,
              backgroundImage: AssetImage(
                AppMedia.welcome_image,
              ),
            ),
            SizedBox(height: AppDimen.h20,),
            Text(AppStrings.addAccount, style: headLine2TextStyle(),),
            SizedBox(height: AppDimen.h20,),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: normalTextStyle(),
                children: [
                  TextSpan(text: AppStrings.read,),
                  TextSpan(
                    text: AppStrings.privacyPolicy,
                    style: normalTextStyle()!.copyWith(
                      color: AppColors.blueColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(text: AppStrings.clickText),
                  TextSpan(
                    text: AppStrings.terms,
                    style: normalTextStyle()!.copyWith(
                      color: AppColors.blueColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const TextSpan(text: AppStrings.dot),
                ],
              ),
            ),
            SizedBox(height: AppDimen.h30,),
            CustomButton(
              onTap: (){
                Get.to(()=>SigninScreen(),binding: SigninBinding());
              },
              title: AppStrings.approvalAndFollowup,
            ),
          ],
        ),
      ),
    );
  }
}


