import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp_demo/util/app_strings.dart';
import 'package:whatsapp_demo/util/app_style.dart';

import '../../../../../util/app_color.dart';
import '../../../../../util/app_dimen.dart';
import '../../../util/managers/font_manager.dart';

class LoadingDialog extends StatelessWidget {
  const LoadingDialog({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Center(
        child: Container(
          width: MediaQuery.of(context).size.width * (85 / 100),
          // padding: EdgeInsets.symmetric(
          //     vertical: AppDimen.h20, horizontal: AppDimen.w20),
          margin: EdgeInsets.symmetric(vertical: AppDimen.h60),
          decoration: BoxDecoration(
              color: AppColors.dividerColor,
              borderRadius: BorderRadius.circular(AppDimen.r5),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppDimen.w70,vertical: AppDimen.h35),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.transparent,
                    radius: AppDimen.r30,
                    child: CircularProgressIndicator(
                      color: AppColors.secondaryColor,
                    ),
                ),
                SizedBox(width: AppDimen.w40,),
                Text(message ?? AppStrings.verifying , style: normalTextStyle()!.copyWith(
                  fontSize: FontSize.s30,
                  fontWeight: FontWeight.w700,
                  color: AppColors.greyColor600,
                ),),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
