import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:whatsapp_demo/feature/view/Auth/CompleteProfileScreen/widgets/profile_image_picker.dart';
import 'package:whatsapp_demo/feature/view_model/Auth/complete_profile_view_model.dart';
import 'package:whatsapp_demo/util/managers/assets_manager.dart';

import '../../../../util/app_color.dart';
import '../../../../util/app_dimen.dart';
import '../../../../util/app_shaerd_data.dart';
import '../../../../util/app_strings.dart';
import '../../../../util/app_style.dart';
import '../../AppWidgets/custom_button.dart';
import '../../AppWidgets/custom_text_field.dart';
import '../SigninScreen/widgets/info_dialog.dart';

class CompleteProfileScreen extends StatelessWidget
{
  const CompleteProfileScreen({super.key});

  @override
  Widget build(BuildContext context)
  {
    CompleteProfileViewModel completeProfileViewModel = Get.find<CompleteProfileViewModel>();
    return GetBuilder<CompleteProfileViewModel>(
      init: completeProfileViewModel,
      builder: (logic) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            body: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppDimen.w50),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: AppDimen.h80),
                    Text(
                      AppStrings.profileInfo,
                      style: headLine2TextStyle(),
                    ),
                    SizedBox(height: AppDimen.h15),
                    Text(AppStrings.addNameAndPhoto,style: normalTextStyle(),),
                    SizedBox(height: AppDimen.h50),
                    ImagePickerWidget(),
                    SizedBox(height: AppDimen.h60),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: logic.nameController,
                            hintText: AppStrings.enterNameHere,
                            keyboardType: TextInputType.text,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            bottomNavigationBar: Container(
              margin: EdgeInsets.symmetric(horizontal: AppDimen.w50).copyWith(
                bottom: AppDimen.h80,
              ),
              child: SizedBox(
                height: AppDimen.h60,
                child: CustomButton(
                  onTap: () {
                    log("logic.nameController : ${logic.nameController.text}");
                    log("check : ${(logic.nameController.text.isEmpty || logic.nameController.text.trim() == '')}");
                    if(logic.nameController.text.isEmpty || logic.nameController.text.trim() == ''){
                      showAnimatedDialog(InfoDialog(message: AppStrings.invalidData,));
                    }else{
                      log("test 1");
                      logic.addUser();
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


