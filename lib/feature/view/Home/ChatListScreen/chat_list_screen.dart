import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp_demo/feature/view/AppWidgets/custom_network_image.dart';
import 'package:whatsapp_demo/feature/view_model/Home/home_list_view_model.dart';
import 'package:whatsapp_demo/util/app_color.dart';
import 'package:whatsapp_demo/util/app_dimen.dart';
import 'package:whatsapp_demo/util/app_style.dart';
import 'package:whatsapp_demo/util/shared_pref_helper.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../util/app_shaerd_data.dart';
import '../../../models/chat_model.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  HomeListViewModel homeListViewModel = Get.find<HomeListViewModel>();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  String? uid;

  @override
  void initState() {
    super.initState();
    uid = SharedPrefHelper.getUid();
    homeListViewModel.fetchChats();
    homeListViewModel.fetchUserData(uid!);

  }

  void debugChats(String userId) {
    _firestore
        .collection("chats")
        .where("participants", arrayContains: userId)
        .get()
        .then((snapshot) {
      print("عدد النتائج: ${snapshot.docs.length}");
      for (var doc in snapshot.docs) {
        print("Chat Doc: ${doc.data()}");
      }
    }).catchError((e) {
      print("خطأ في الاستعلام: $e");
    });
  }


  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeListViewModel>(
      init: homeListViewModel,
      builder: (logic) {
        return Scaffold(
          body: StreamBuilder<List<ChatModel>>(
            stream: logic.getUserChats(uid!),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return SizedBox.shrink();
              }

              if (!snapshot.hasData || snapshot.data!.isEmpty)
              {
                return Center(
                  child: Text("لا يوجد دردشات حتى الان",style: normalTextStyle(),),
                );
              }

              final chats = snapshot.data!;
              chats.sort();

              return ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: chats.length,
                itemBuilder: (context, index) {
                  final chat = chats[index];
                  return ChatCardWidget(
                    chatModel: chat,
                    currentUserId: uid!,
                    usersCache: logic.usersCache,
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}

class ChatCardWidget extends StatelessWidget {
  final ChatModel chatModel;
  final String currentUserId;
  final Map<String, Map<String, dynamic>> usersCache;

  const ChatCardWidget({
    super.key,
    required this.chatModel,
    required this.currentUserId,
    required this.usersCache,
  });

  @override
  Widget build(BuildContext context) {
    final chatName = chatModel.getChatName(currentUserId,);
    final chatPhoto = chatModel.getChatPhoto(currentUserId,);

    return GestureDetector(
      onTap: (){
        log("chatName : $chatName");
        log("chatPhoto : $chatPhoto");
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: AppDimen.w20, vertical: AppDimen.h10),
        width: double.infinity,
        child: Row(
          children: [
            UserImage(imageUrl: chatPhoto),
            SizedBox(width: AppDimen.w20),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(chatName, style: contactNameStyle()),
                      Text(
                        formatChatDateTime(chatModel.lastMessage!.sentAt),
                        style: contactTimeStyle(),
                      ),
                    ],
                  ),
                  Text(chatModel.lastMessage?.text ?? "", style: contactMessageStyle()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UserImage extends StatelessWidget {
  const UserImage({
    super.key,
    required this.imageUrl,
    this.radius,
  });

  final String? imageUrl;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: CircleAvatar(
        radius: radius ?? AppDimen.r50,
        backgroundColor: AppColors.transparent,
        child: SizedBox.expand(
          child: CustomNetworkImage(
            imageUrl: imageUrl,
          ),
        ),
      ),
    );
  }
}
