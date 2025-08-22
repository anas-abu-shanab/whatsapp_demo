import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:whatsapp_demo/feature/view/Auth/SigninScreen/binding/signIn_binding.dart';
import 'package:whatsapp_demo/feature/view/Auth/SigninScreen/widgets/info_dialog.dart';
import 'package:whatsapp_demo/feature/view/Auth/SplashScreen/splash_screen.dart';
import 'package:whatsapp_demo/feature/view_model/Auth/signin_view_model.dart';
import 'package:whatsapp_demo/util/app_color.dart';
import 'package:whatsapp_demo/util/app_dimen.dart';
import 'package:whatsapp_demo/util/app_strings.dart';
import 'package:whatsapp_demo/util/managers/font_manager.dart';

import '../../../../util/app_shaerd_data.dart';
import '../../../../util/app_style.dart';
import '../../AppWidgets/custom_button.dart';
import '../../AppWidgets/custom_text_field.dart';
import '../../AppWidgets/loading_dialog.dart';
import '../CountryPickerScreen/country_picker_screen.dart';
import '../VerificationScreen/verification_screen.dart';

class SigninScreen extends StatelessWidget {
  const SigninScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SigninViewModel controller = Get.find<SigninViewModel>();

    return GetBuilder<SigninViewModel>(
      init: SigninViewModel(),
      builder: (logic) {
        return Directionality(
          textDirection: TextDirection.ltr,
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.whiteColor,
              elevation: 0,
              automaticallyImplyLeading: false,
              actions: [
                IconButton(
                  onPressed: () {},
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
                    AppStrings.enterPhoneNumber,
                    style: headLine2TextStyle(),
                  ),
                  SizedBox(height: AppDimen.h15),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: normalTextStyle(),
                      children: [
                        TextSpan(text: AppStrings.needToConfirmYourNumber),
                        TextSpan(
                          text: AppStrings.whatsMyNumber,
                          style: normalTextStyle()!.copyWith(
                            color: AppColors.blueColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppDimen.w70),
                    child: Column(
                      children: [
                        SizedBox(height: AppDimen.h30),
                        GestureDetector(
                          onTap: (){
                            Get.to(()=> CountryPickerScreen());
                          },
                          child: CustomTextField(
                            controller: logic.countryController,
                            withSuffix: true,
                            textAlign: TextAlign.center,
                            enabled: false,
                            style: textFieldStyle()!.copyWith(
                              fontSize: FontSize.s30,
                            ),
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                          ),
                        ),
                        SizedBox(height: AppDimen.h20),
                        Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: CustomTextField(
                                controller: logic.countryCodeController,
                                focusNode: logic.countryCodeFocusNode,
                                withPrefix: true,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(3),
                                ],
                                onChange: (val){
                                  logic.onCountryCodeChange(val);
                                },
                              ),
                            ),
                            SizedBox(width: AppDimen.w20),
                            Expanded(
                              flex: 9,
                              child: CustomTextField(
                                controller: logic.phoneNumberController,
                                focusNode: logic.phoneNumberFocusNode,
                                hintText: AppStrings.phoneNumber,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(10),
                                ],

                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: Container(
              margin: EdgeInsets.symmetric(horizontal: AppDimen.w50).copyWith(
                bottom: AppDimen.h80,
              ),
              child: SizedBox(
                height: AppDimen.h60,
                child: CustomButton(
                  onTap: (){
                    if(logic.validateData()){
                      logic.sendVerificationCode(context);
                    }else{
                      showAnimatedDialog(InfoDialog(message: AppStrings.invalidData,));
                    }
                  },
                  title: AppStrings.next,
                ),
              ),
            ),
          ),
        );
      }
    );
  }
}


