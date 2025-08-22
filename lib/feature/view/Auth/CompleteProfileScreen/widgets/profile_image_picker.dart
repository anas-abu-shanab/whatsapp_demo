import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../util/app_color.dart';
import '../../../../../util/app_dimen.dart';
import '../../../../../util/managers/assets_manager.dart';
import '../../../../view_model/Auth/complete_profile_view_model.dart';

class ImagePickerWidget extends StatelessWidget
{
  const ImagePickerWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context)
  {
    CompleteProfileViewModel logic = Get.find<CompleteProfileViewModel>();
    return GestureDetector(
      onTap: (){
        logic.pickImage();
      },
      child: Stack(
        children: [
          CircleAvatar(
            radius: AppDimen.r160,
            backgroundColor: AppColors.greyColor,
            backgroundImage: logic.selectedImage != null
                ? FileImage(logic.image!)
                : AssetImage(AppMedia.default_user_image),
          ),
          PositionedDirectional(
            bottom: AppDimen.h10,
            start: AppDimen.w15,
            child: CircleAvatar(
              radius: AppDimen.r40,
              backgroundColor: AppColors.whiteColor,
              child: CircleAvatar(
                radius: AppDimen.r35,
                backgroundColor: AppColors.secondaryColor,
                child: Icon(logic.selectedImage!= null ? Icons.edit : Icons.add , color: AppColors.whiteColor,size: AppDimen.r50,),
              ),
            ),
          ),
        ],
      ),
    );
  }
}