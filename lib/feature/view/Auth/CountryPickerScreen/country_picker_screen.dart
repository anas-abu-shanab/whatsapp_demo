import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp_demo/util/app_color.dart';
import 'package:whatsapp_demo/util/app_dimen.dart';
import 'package:whatsapp_demo/util/managers/font_manager.dart';

import '../../../../util/app_style.dart';
import '../../../view_model/Auth/signin_view_model.dart';

class CountryPickerScreen extends StatelessWidget {
  const CountryPickerScreen({super.key});


  @override
  Widget build(BuildContext context) {
    final SigninViewModel logic = Get.find<SigninViewModel>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back,color: AppColors.blackColor.withOpacity(0.75),size: AppDimen.r50,),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            onPressed: (){},
            icon: Icon(Icons.search,color: AppColors.blackColor.withOpacity(0.75),size: AppDimen.r50,),
          ),
          SizedBox(width: AppDimen.w10,),
        ],
        title: Text("اختر دولة",style: appBarTitleStyle(),),
      ),
      body: Column(
        children: [
          Divider(color: AppColors.dividerColor,),
          Expanded(
            child: ListView.separated(
              itemCount: logic.countryList.length,
              itemBuilder: (context, index) {
                final country = logic.countryList[index];
                return GestureDetector(
                  onTap: () {
                    logic.changeSelectedCountry(country);
                    Get.back();
                  },
                  child: Container(
                    width: double.infinity,
                    color: AppColors.transparent,
                    padding: EdgeInsets.symmetric(horizontal: AppDimen.w40,vertical: AppDimen.h15),
                    child: Row(
                      children: [
                        Image.asset(
                          country.flag,
                          width: AppDimen.w40,
                        ),
                        SizedBox(width: AppDimen.w30,),
                        Text(country.name,style: headLine3TextStyle(),),
                        Spacer(),
                        Text("${country.prefix}+",style: normalTextStyle()!.copyWith(
                          fontSize: FontSize.s32,
                          fontWeight: FontWeight.bold,
                        ),),
                      ],
                    ),
                  ),
                );
              },
              separatorBuilder: (context , index){
                return Divider(color: AppColors.dividerColor,);
              },
            ),
          ),
        ],
      ),
    );
  }
}
