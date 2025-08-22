import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp_demo/util/app_strings.dart';
import 'package:whatsapp_demo/util/app_style.dart';

import '../../../../../util/app_color.dart';
import '../../../../../util/app_dimen.dart';

class InfoDialog extends StatelessWidget {
  const InfoDialog({super.key, required this.message});

  final String message;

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
              borderRadius: BorderRadius.circular(AppDimen.r50),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppDimen.w60,vertical: AppDimen.h25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(message , style: normalTextStyle(),),
                SizedBox(height: AppDimen.h40,),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                    child: GestureDetector(
                      onTap: (){
                        Get.back();
                      },
                      child: Text(AppStrings.ok , style: normalTextStyle()!.copyWith(
                        color: AppColors.secondaryColor,
                      ),
                      ),
                    ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
