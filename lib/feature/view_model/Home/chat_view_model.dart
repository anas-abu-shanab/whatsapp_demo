import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:whatsapp_demo/feature/models/user_model.dart';
import 'package:whatsapp_demo/util/shared_pref_helper.dart';
import '../../../util/app_shaerd_data.dart';
import '../../models/chat_model.dart';
import '../../models/message_model.dart';

class ChatRoomViewModel extends GetxController {

  @override
  void onInit() {
    super.onInit();
    // بعد أول فريم من بناء الواجهة انزل لآخر رسالة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
      currentUserId = SharedPrefHelper.getUid();
      currentUser = SharedPrefHelper.getUserData();
      log("Chat id : $chatId");
      chatId = SharedPrefHelper.getRoomId();
      log("Chat id 2 : $chatId");
    });
  }

  String? currentUserId;
  UserModel? currentUser;
  String? chatId;

  final TextEditingController messageController = TextEditingController();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final ScrollController scrollController = ScrollController();

  List<MessageModel> messages = [];
  // List<MessageModel> messages = [
  //   MessageModel(
  //     id: "1",
  //     senderId: "user1",
  //     text: "مرحبا 👋",
  //     type: MessageType.text,
  //     sentAt: DateTime.now().subtract(const Duration(minutes: 5)),
  //     status: MessageStatus.seen,
  //   ),
  //   MessageModel(
  //     id: "2",
  //     senderId: SharedPrefHelper.getUid()!,
  //     text: "اهلا، كيفك؟",
  //     type: MessageType.text,
  //     sentAt: DateTime.now().subtract(const Duration(minutes: 4)),
  //     status: MessageStatus.seen,
  //   ),
  //   MessageModel(
  //     id: "3",
  //     senderId: "user1",
  //     text: "الحمد لله وانت؟",
  //     type: MessageType.text,
  //     sentAt: DateTime.now().subtract(const Duration(minutes: 3)),
  //     status: MessageStatus.seen,
  //   ),MessageModel(
  //     id: "3",
  //     senderId: "user1",
  //     text: "الحمد لله وانت؟",
  //     type: MessageType.text,
  //     sentAt: DateTime.now().subtract(const Duration(minutes: 3)),
  //     status: MessageStatus.seen,
  //   ),MessageModel(
  //     id: "3",
  //     senderId: "user1",
  //     text: "الحمد لله وانت؟",
  //     type: MessageType.text,
  //     sentAt: DateTime.now().subtract(const Duration(minutes: 3)),
  //     status: MessageStatus.seen,
  //   ),MessageModel(
  //     id: "3",
  //     senderId: "user1",
  //     text: "الحمد لله وانت؟",
  //     type: MessageType.text,
  //     sentAt: DateTime.now().subtract(const Duration(minutes: 3)),
  //     status: MessageStatus.seen,
  //   ),MessageModel(
  //     id: "3",
  //     senderId: "user1",
  //     text: "الحمد لله وانت؟",
  //     type: MessageType.text,
  //     sentAt: DateTime.now().subtract(const Duration(minutes: 3)),
  //     status: MessageStatus.seen,
  //   ),MessageModel(
  //     id: "3",
  //     senderId: "user1",
  //     text: "الحمد لله وانت؟",
  //     type: MessageType.text,
  //     sentAt: DateTime.now().subtract(const Duration(minutes: 3)),
  //     status: MessageStatus.seen,
  //   ),
  //   MessageModel(
  //     id: "2",
  //     senderId: SharedPrefHelper.getUid()!,
  //     text: "اهلا، كيفك؟",
  //     type: MessageType.text,
  //     sentAt: DateTime.now().subtract(const Duration(minutes: 4)),
  //     status: MessageStatus.seen,
  //   ),MessageModel(
  //     id: "2",
  //     senderId: SharedPrefHelper.getUid()!,
  //     text: "اهلا، كيفك؟",
  //     type: MessageType.text,
  //     sentAt: DateTime.now().subtract(const Duration(minutes: 4)),
  //     status: MessageStatus.seen,
  //   ),MessageModel(
  //     id: "2",
  //     senderId: SharedPrefHelper.getUid()!,
  //     text: "اهلا، كيفك؟",
  //     type: MessageType.text,
  //     sentAt: DateTime.now().subtract(const Duration(minutes: 4)),
  //     status: MessageStatus.seen,
  //   ),MessageModel(
  //     id: "2",
  //     senderId: SharedPrefHelper.getUid()!,
  //     text: "اهلا، كيفك؟",
  //     type: MessageType.text,
  //     sentAt: DateTime.now().subtract(const Duration(minutes: 4)),
  //     status: MessageStatus.seen,
  //   ),MessageModel(
  //     id: "2",
  //     senderId: SharedPrefHelper.getUid()!,
  //     text: "اهلا، كيفك؟",
  //     type: MessageType.text,
  //     sentAt: DateTime.now().subtract(const Duration(minutes: 4)),
  //     status: MessageStatus.seen,
  //   ),MessageModel(
  //     id: "2",
  //     senderId: SharedPrefHelper.getUid()!,
  //     text: "اهلا، كيفك؟",
  //     type: MessageType.text,
  //     sentAt: DateTime.now().subtract(const Duration(minutes: 4)),
  //     status: MessageStatus.seen,
  //   ),MessageModel(
  //     id: "2",
  //     senderId: SharedPrefHelper.getUid()!,
  //     text: "اهلا، كيفك؟",
  //     type: MessageType.text,
  //     sentAt: DateTime.now().subtract(const Duration(minutes: 4)),
  //     status: MessageStatus.seen,
  //   ),MessageModel(
  //     id: "2",
  //     senderId: SharedPrefHelper.getUid()!,
  //     text: "اهلا، كيفك؟",
  //     type: MessageType.text,
  //     sentAt: DateTime.now().subtract(const Duration(minutes: 4)),
  //     status: MessageStatus.seen,
  //   ),MessageModel(
  //     id: "2",
  //     senderId: SharedPrefHelper.getUid()!,
  //     text: "اهلا، كيفك؟",
  //     type: MessageType.text,
  //     sentAt: DateTime.now().subtract(const Duration(minutes: 4)),
  //     status: MessageStatus.seen,
  //   ),
  // ];

  void _scrollToBottom() {
    if (scrollController.hasClients) {
      scrollController.jumpTo(
        scrollController.position.maxScrollExtent,
      );
    }
  }

  Stream<List<MessageModel>> getMessagesStream() {
    return _firestore
        .collection("chats")
        .doc(chatId)
        .collection("messages")
        .orderBy("timestamp", descending: false)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => MessageModel.fromMap(doc.data(), doc.id))
        .toList());
  }
  //
  // Future<void> sendMessage() async {
  //   String text = messageController.text.trim();
  //   if (text.isEmpty) return;
  //
  //   final tempMessage = MessageModel(
  //     id: UniqueKey().toString(),
  //     senderId: currentUserId,
  //     text: text,
  //     type: MessageType.text,
  //     timestamp: DateTime.now(),
  //     status: MessageStatus.sending,
  //   );
  //
  //   messages.insert(0, tempMessage);
  //   update();
  //   messageController.clear();
  //
  //   try {
  //     final docRef = await _firestore
  //         .collection("chats")
  //         .doc(chatId)
  //         .collection("messages")
  //         .add(tempMessage.toMap());
  //
  //     await docRef.update({"status": MessageStatus.sent.name});
  //
  //     int index = messages.indexWhere((msg) => msg.id == tempMessage.id);
  //     if (index != -1) {
  //       messages[index] = messages[index].copyWith(
  //         status: MessageStatus.sent,
  //         id: docRef.id,
  //       );
  //       update();
  //     }
  //   } catch (e) {
  //     int index = messages.indexWhere((msg) => msg.id == tempMessage.id);
  //     if (index != -1) {
  //       messages[index] =
  //           messages[index].copyWith(status: MessageStatus.failed);
  //       update();
  //     }
  //   }
  // }


  Future<void> sendMessage(UserModel otherUserData) async {
    String text = messageController.text.trim();
    if (text.isEmpty) return;

    messageController.clear();

    final chatId = generateChatId(currentUserId!, otherUserData.uid);
    final chatRef = _firestore.collection("chats").doc(chatId);

    final chatDoc = await chatRef.get();

    final newMessage = MessageModel(
      id: "",
      senderId: currentUserId!,
      text: text,
      type: MessageType.text,
      sentAt: DateTime.now(),
      status: MessageStatus.sending,
    );

    try {
      // 1- إذا ما فيه شات، أنشئه
      if (!chatDoc.exists) {
        final chatModel = ChatModel(
          id: chatId,
          isGroup: false,
          participants: [
            {
              "uid": currentUserId!,
              "name": currentUser!.name,
              "photoUrl": currentUser!.photoUrl,
            },
            {
              "uid": otherUserData.uid,
              "name": otherUserData.name,
              "photoUrl": otherUserData.photoUrl,
            }
          ],
          lastMessage: newMessage,
          unreadCount: {
            currentUserId!: 0,
            otherUserData.uid: 1,
          },
        );

        // ⬅️ إضافة participantsUids لتسهيل البحث
        final data = chatModel.toMap();
        data["participantsUids"] = [currentUserId!, otherUserData.uid];

        await chatRef.set(data);
      }

      // 2- أضف الرسالة إلى Firestore
      final docRef =
      await chatRef.collection("messages").add(newMessage.toMap());

      // 3- حدّث حالة الرسالة
      await docRef.update({"status": MessageStatus.sent.name});

      // 4- حدّث بيانات المحادثة
      await chatRef.update({
        "lastMessage": newMessage.copyWith(
          id: docRef.id,
          status: MessageStatus.sent,
        ).toMap(),
        "unreadCount.${otherUserData.uid}": FieldValue.increment(1),
        "unreadCount.$currentUserId": 0,
      });

      // 5- أضفها محليًا
      messages.add(newMessage.copyWith(
        id: docRef.id,
        status: MessageStatus.sent,
      ));
      update();

      Future.delayed(const Duration(milliseconds: 100), _scrollToBottom);
    } catch (e) {
      print("خطأ أثناء إرسال الرسالة: $e");
    }
  }




  // Future<void> sendMessage() async {
  //   String text = messageController.text.trim();
  //
  //   if (text.isEmpty) return;
  //
  //   messageController.clear();
  //
  //
  //   final chatRef = _firestore.collection("chats").doc(chatId);
  //
  //
  //   final chatDoc = await chatRef.get();
  //   if (!chatDoc.exists) {
  //     await chatRef.set({
  //       "createdAt": FieldValue.serverTimestamp(),
  //       "members": [currentUserId], // هنا تقدر تضيف كل أعضاء الشات
  //     });
  //   }
  //
  //
  //   final newMessage = MessageModel(
  //     id: "",
  //     senderId: currentUserId!,
  //     text: text,
  //     type: MessageType.text,
  //     sentAt: DateTime.now(),
  //     status: MessageStatus.sending,
  //   );
  //
  //   try {
  //     // 6- إضافة الرسالة إلى فايرستور
  //     final docRef = await chatRef.collection("messages").add(newMessage.toMap());
  //
  //     // 7- تحديث حالة الرسالة في فايرستور
  //     await docRef.update({"status": MessageStatus.sent.name});
  //
  //     // 8- إضافة محليًا في الليست (مع ID الحقيقي)
  //     messages.add(newMessage.copyWith(
  //       id: docRef.id,
  //       status: MessageStatus.sent,
  //     ));
  //     update();
  //
  //     // 9- تمرير السكرول لأسفل
  //     Future.delayed(Duration(milliseconds: 100), _scrollToBottom);
  //   } catch (e) {
  //     print("خطأ أثناء إرسال الرسالة: $e");
  //   }
  // }


  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }
}
