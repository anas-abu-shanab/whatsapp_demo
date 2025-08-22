import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp_demo/feature/models/user_model.dart';
import 'package:whatsapp_demo/feature/view/Home/ChatRoom/widgets/chat_input_bar.dart';
import 'package:whatsapp_demo/feature/view/Home/ChatRoom/widgets/chat_room_header.dart';
import 'package:whatsapp_demo/feature/view/Home/ChatRoom/widgets/message_bubble.dart';
import 'package:whatsapp_demo/util/managers/assets_manager.dart';
import '../../../../util/app_dimen.dart';
import '../../../../util/app_shaerd_data.dart';
import '../../../../util/shared_pref_helper.dart';
import '../../../models/message_model.dart';
import '../../../view_model/Home/chat_view_model.dart';

class ChatRoom extends StatefulWidget
{
  const ChatRoom({super.key, required this.otherUser,});

  final UserModel otherUser;

  @override
  State<ChatRoom> createState() => _ChatRoomState();
}

class _ChatRoomState extends State<ChatRoom>
{

  @override
  void initState()
  {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_)
      async {
      String uid = SharedPrefHelper.getUid() ?? '';
      String userId = widget.otherUser.uid;
      String roomId = generateChatId(uid , userId);

      await SharedPrefHelper.saveRoomId(roomId);

      Get.put(ChatRoomViewModel()).update();

      }

    );
  }

  @override
  Widget build(BuildContext context)
  {
    return GetBuilder<ChatRoomViewModel>(
      init: ChatRoomViewModel(),
      builder: (controller)
      {
        return Scaffold(
          appBar: ChatRoomHeader(height: AppDimen.h85 , otherUser: widget.otherUser,),
          body: Stack(
            children: [
              Container(
                height: double.infinity,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppMedia.chat_background_light),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: StreamBuilder<List<MessageModel>>(
                      stream: controller.getMessagesStream(),
                      builder: (context, snapshot)
                      {
                        if (snapshot.connectionState == ConnectionState.waiting)
                        {
                          return SizedBox.shrink();
                        }

                        if (!snapshot.hasData || snapshot.data!.isEmpty)
                        {
                          return SizedBox.shrink();
                        }

                        final messages = snapshot.data!;

                        return ListView.builder(
                          controller: controller.scrollController,
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          itemCount: messages.length,
                          itemBuilder: (context, index)
                          {
                            final msg = messages[index];
                            return MessageBubble(
                              isMe: msg.senderId == controller.currentUserId,
                              text: msg.text ?? "",
                              time: "${msg.sentAt.hour}:${msg.sentAt.minute.toString().padLeft(2, "0")}",
                              isSeen: msg.status == MessageStatus.seen,
                            );
                          },
                        );
                      },
                    ),
                  ),
                  ChatInputBar(otherUser: widget.otherUser,),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
