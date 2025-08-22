import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp_demo/feature/view_model/Home/chat_view_model.dart';
import 'package:whatsapp_demo/util/app_color.dart';
import 'package:whatsapp_demo/util/app_dimen.dart';
import 'package:whatsapp_demo/util/app_style.dart';

import '../../../../models/user_model.dart';
import '../../../../view_model/Home/input_message_view_model.dart';

class ChatInputBar extends StatelessWidget {
  const ChatInputBar({super.key, required this.otherUser,});

  final UserModel otherUser;

  @override
  Widget build(BuildContext context) {
    ChatRoomViewModel logic = Get.find<ChatRoomViewModel>();
    InputMessageViewModel inputMessageViewModel = Get.put(InputMessageViewModel());
    return GetBuilder<InputMessageViewModel>(
      builder: (context) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: AppDimen.w20, vertical: AppDimen.h20),
          color: Colors.transparent,
          child: Row(
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: AppDimen.w20 , vertical: AppDimen.h5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppDimen.r50),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      IconButton(
                        icon: Icon(Icons.emoji_emotions_outlined,
                            color: AppColors.greyColor,  size: AppDimen.r50),
                        onPressed: () {},
                      ),
                      Expanded(
                        child: TextField(
                          controller: logic.messageController,
                          maxLines: 5,
                          minLines: 1,
                          textInputAction: TextInputAction.send,
                          decoration: InputDecoration(
                            hintText: "مراسلة",
                            hintStyle: hintTextStyle(),
                            border: InputBorder.none,
                          ),
                          onChanged: (value){
                            inputMessageViewModel.update();
                          },
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.attach_file, color: AppColors.greyColor,size: AppDimen.r45,),
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: const Icon(Icons.camera_alt_outlined,
                            color: Colors.grey),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: AppDimen.w10),
              CircleAvatar(
                radius: AppDimen.r40,
                backgroundColor: AppColors.voiceButton,
                child: IconButton(
                  icon: Icon(
                    logic.messageController.text.isEmpty ? Icons.mic : Icons.send,
                    color: Colors.white ,
                    size: AppDimen.r45,),
                  onPressed: () {
                    if(logic.messageController.text.isNotEmpty){
                      logic.sendMessage(otherUser);
                    }
                  },
                ),
              ),
            ],
          ),
        );
      }
    );
  }
}
