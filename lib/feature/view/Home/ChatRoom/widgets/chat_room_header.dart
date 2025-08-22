import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp_demo/util/app_color.dart';
import 'package:whatsapp_demo/util/app_dimen.dart';

import '../../../../../util/app_style.dart';
import '../../../../models/user_model.dart';
import '../../ChatListScreen/chat_list_screen.dart';

class ChatRoomHeader extends StatelessWidget implements PreferredSizeWidget {
  final double? height;
  final UserModel otherUser;

  const ChatRoomHeader({super.key, this.height, required this.otherUser});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      alignment: AlignmentDirectional.centerStart,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            color: Colors.white,
            padding: EdgeInsets.symmetric(horizontal: AppDimen.w10 ).copyWith(
              top: AppDimen.h40,
              // bottom: AppDimen.h20,
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: (){
                    Get.back();
                  },
                  child: Icon(Icons.arrow_back , color: AppColors.blackColor, size: AppDimen.r50,),
                ),
                SizedBox(width: AppDimen.w10),
                UserImage(imageUrl: otherUser.photoUrl, radius: AppDimen.r45,),
                SizedBox(width: AppDimen.w20),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: AppDimen.w250,
                        child: Text(
                          otherUser.name ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: contactNameStyle(),
                        ),
                      ),
                      Text(getStatus(otherUser), style: contactMessageStyle()),
                    ],
                  ),
                ),
                Icon(Icons.video_camera_front_outlined,color: AppColors.blackColor,size: AppDimen.r45,),
                SizedBox(width: AppDimen.w30,),
                Icon(Icons.call,color: AppColors.blackColor,size: AppDimen.r45,),
                SizedBox(width: AppDimen.w30,),
                Icon(Icons.more_vert_sharp,color: AppColors.blackColor,size: AppDimen.r45,),
                SizedBox(width: AppDimen.w30,),
              ],
            ),
          ),
          SizedBox(height: AppDimen.h15,),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height ?? AppDimen.h130);

  String getStatus(UserModel user){
    if(user.isOnline){
      return "متصل الان";
    }else{
      return user.lastSeen.toString();
    }
  }
}
