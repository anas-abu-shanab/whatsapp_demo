import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp_demo/feature/view/Home/BNBScreen/widgets/bnb_item.dart';
import 'package:whatsapp_demo/feature/view_model/Home/bnb_view_model.dart';
import 'package:whatsapp_demo/util/app_style.dart';

import '../../../../util/app_color.dart';
import '../../../../util/app_dimen.dart';

class BnbScreen extends StatelessWidget {
  const BnbScreen({super.key});

  @override
  Widget build(BuildContext context) {
    BnbViewModel bnbViewModel = Get.find<BnbViewModel>();
    return GetBuilder<BnbViewModel>(
        init: bnbViewModel,
        builder: (logic) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.whiteColor,
              title: Text(
                "واتساب",
                style: appBarTitleStyle()!.copyWith(
                color: AppColors.secondaryColor,
              ),),
              surfaceTintColor: Colors.white,
              actions: [
                Icon(Icons.camera_alt_outlined,color: AppColors.blackColor,size: AppDimen.r45,),
                SizedBox(width: AppDimen.w30,),
                Icon(Icons.search,color: AppColors.blackColor,size: AppDimen.r45,),
                SizedBox(width: AppDimen.w30,),
                PopupMenuButton<int>(
                  icon: Icon(Icons.more_vert_sharp,color: AppColors.blackColor,size: AppDimen.r45,),
                  onSelected: (value) {
                    if (value == 1) {
                      logic.logout();
                    } else if (value == 0) {

                    }
                  },
                  itemBuilder: (BuildContext context) => <PopupMenuEntry<int>>[
                    PopupMenuItem<int>(
                      value: 0,
                      child: Row(
                        children: [
                          Icon(Icons.dark_mode , color: AppColors.greyColor600,),
                          SizedBox(width: AppDimen.w20,),
                          Text("الوضع الداكن" , style: logoutStyle()!.copyWith(
                            color: AppColors.blackColor.withOpacity(0.8),
                          ),),
                        ],
                      ),
                    ),
                    PopupMenuItem<int>(
                      value: 1,
                      child: Row(
                        children: [
                          Icon(Icons.logout , color: AppColors.errorColor,),
                          SizedBox(width: AppDimen.w20,),
                          Text("تسجيل الدخول" , style: logoutStyle(),),
                        ],
                      ),
                    ),

                  ],
                ),
                SizedBox(width: AppDimen.w30,),
              ],
            ),
            body: Column(
              children: [
                Divider(
                  color: AppColors.dividerColor,
                ),
                Expanded(
                  child: Container(
                    alignment: Alignment.center,
                    width: double.infinity,
                    height: double.infinity,
                    child: logic.screens[logic.selectedBNBIndex].screen,
                  ),
                ),
              ],
            ),
            bottomNavigationBar: Container(
              height: AppDimen.h97,
              color: AppColors.whiteColor,
              width: double.infinity,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: logic.screens.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, i) {
                  return BNBItem(
                    title: logic.screens[i].title,
                    selectedIcon: logic.screens[i].selectedIcon,
                    unSelectedIcon: logic.screens[i].unSelectedIcon,
                    isSelected: i == logic.selectedBNBIndex,
                    onTap: () {
                      logic.changeSelectedIndex(i);
                    },
                  );
                },
              ),
            ),
          );
        });
  }
}
