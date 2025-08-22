import 'package:flutter/material.dart';

import '../../../util/app_color.dart';
import '../../../util/app_dimen.dart';
import '../../../util/managers/font_manager.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key, required this.onTap, required this.title,
  });

  final Function onTap;
  final String title;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        onTap();
      },
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(vertical: AppDimen.h10),
        width: double.infinity,
        decoration: BoxDecoration(
            color: AppColors.secondaryColor,
            borderRadius: BorderRadius.circular(AppDimen.r50)
        ),
        child: Text(title , style: TextStyle(color: AppColors.whiteColor , fontSize: FontSize.s30),),
      ),
    );
  }
}