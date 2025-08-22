import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:whatsapp_demo/feature/view_model/Auth/signin_view_model.dart';

import '../../../../util/app_color.dart';
import '../../../../util/app_dimen.dart';
import '../../../../util/app_style.dart';

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<SigninViewModel>();

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.whiteColor,
          elevation: 0,
          automaticallyImplyLeading: false,
          actions: [
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: Icon(Icons.close, color: AppColors.blackColor , size: AppDimen.r50,),
            )
          ],
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppDimen.w50),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              SizedBox(height: AppDimen.h20),
              Text(
                "جار التحقق من رقمك",
                style: headLine2TextStyle(),
              ),

              SizedBox(height: AppDimen.h20),

              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: normalTextStyle(),
                  children: [
                    const TextSpan(
                      text: "تم إرسال رسالة نصية إلى ",
                    ),
                    TextSpan(
                      text: "${logic.countryCodeController.text}${logic.phoneNumberController.text}+ ",
                      style: headLine3TextStyle(),
                    ),
                    const TextSpan(text: " "),
                    TextSpan(
                      text: "رقم غير صحيح؟",
                      style: normalTextStyle()!.copyWith(
                        color: AppColors.blueColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: AppDimen.h30),

              Form(
                // key: controller.formKey,
                child: PinCodeTextField(
                  appContext: context,
                  controller: logic.codeController,
                  length: 6,
                  autoFocus: true,
                  keyboardType: TextInputType.number,
                  textStyle: const TextStyle(fontSize: 20),
                  animationType: AnimationType.none,
                  mainAxisAlignment: MainAxisAlignment.center,

                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.underline,
                    fieldWidth: AppDimen.w30,
                    fieldHeight: AppDimen.h40,
                    inactiveColor: AppColors.greyColor,
                    selectedColor: AppColors.blackColor,
                    activeColor: AppColors.blackColor,
                    activeFillColor: Colors.transparent,
                    selectedFillColor: Colors.transparent,
                    inactiveFillColor: Colors.transparent,
                  ),

                  separatorBuilder: (context , index) {
                    if (index == 2) {
                      return SizedBox(width: AppDimen.w50); //
                    }
                    return SizedBox(width: AppDimen.w15); //
                  },

                  onCompleted: (value) {
                    logic.checkVerificationCode();
                  },
                ),
              ),
              SizedBox(height: AppDimen.h10),
              SizedBox(
                width: AppDimen.w400,
                child: Divider(
                  height: AppDimen.h10,
                  thickness: AppDimen.h4,
                  color: Colors.grey.shade400,
                ),
              ),
              SizedBox(height: AppDimen.h40),

              GestureDetector(
                onTap: (){},
                child: Text(
                  "ألم تتلق الكود؟",
                  style: normalTextStyle()!.copyWith(
                    color: AppColors.secondaryColor,
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
