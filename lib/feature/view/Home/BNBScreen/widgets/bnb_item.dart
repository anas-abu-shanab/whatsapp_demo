import 'package:flutter/material.dart';
import 'package:whatsapp_demo/util/app_style.dart';

import '../../../../../util/app_color.dart';
import '../../../../../util/app_dimen.dart';

class BNBItem extends StatelessWidget
{
  const BNBItem({
    super.key,
    required this.onTap,
    required this.title,
    required this.isSelected,
    required this.selectedIcon,
    required this.unSelectedIcon,
  });

  final Function onTap;
  final String title;
  final IconData selectedIcon;
  final IconData unSelectedIcon;
  final bool isSelected;

  @override
  Widget build(BuildContext context)
  {
    return GestureDetector(
      onTap: ()
      {
        onTap();
      },
      child: Container(
        width: MediaQuery.of(context).size.width / 4,
        color: AppColors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: AppDimen.w30 , vertical: AppDimen.h5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppDimen.r25),
                color:  AppColors.secondaryColor.withOpacity(isSelected ? 0.3 : 0)
              ),
              child: Icon(
                isSelected ? selectedIcon : unSelectedIcon,
                color:  isSelected ? AppColors.secondaryColor : AppColors.greyColor600,
                size: AppDimen.r40,
              ),
            ),
            SizedBox(
              height: AppDimen.h5,
            ),
            Text(
              title,
              style: normalTextStyle()!.copyWith(
                color: isSelected ? AppColors.blackColor : AppColors.greyColor600,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
            SizedBox(
              height: AppDimen.h20,
            ),
          ],
        ),
      ),
    );
  }
}
