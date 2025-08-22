import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../feature/models/user_model.dart';
import '../../../feature/models/chat_model.dart';
import '../Fcm/fcm_service.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final FCMService _fcmService = FCMService();

  // =================== Users ===================

  Future<void> createUser(UserModel user) async {
    try {
      await _firestore.collection("users").doc(user.uid).set(user.toMap());
    } catch (e) {
      throw Exception("Saving user failed: $e");
    }
  }

  Future<UserModel?> getUser(String uid) async {
    try {
      final doc = await _firestore.collection("users").doc(uid).get();
      if (doc.exists) {
        return UserModel.fromMap(doc.data()!);
      }
      return null;
    } catch (e) {
      throw Exception("Fetching user failed: $e");
    }
  }

  Future<List<UserModel>> getAllUsers() async {
    try {
      final snapshot = await _firestore.collection("users").get();
      return snapshot.docs.map((doc) => UserModel.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception("Fetching all users failed: $e");
    }
  }

  Future<void> updateUser(String uid, Map<String, dynamic> data) async {
    try {
      await _firestore.collection("users").doc(uid).update(data);
    } catch (e) {
      throw Exception("Updating user failed: $e");
    }
  }

  // =================== Chats ===================

  Future<void> createChat(ChatModel chat) async {
    try {
      await _firestore.collection("chats").doc(chat.id).set(chat.toMap());
    } catch (e) {
      throw Exception("Creating chat failed: $e");
    }
  }

  Future<ChatModel?> getChat(String chatId) async {
    try {
      final doc = await _firestore.collection("chats").doc(chatId).get();
      if (doc.exists) {
        return ChatModel.fromMap(doc.data()!);
      }
      return null;
    } catch (e) {
      throw Exception("Fetching chat failed: $e");
    }
  }

  Future<List<ChatModel>> getAllChats() async {
    try {
      final snapshot = await _firestore.collection("chats").orderBy('lastMessageTime', descending: true).get();
      return snapshot.docs.map((doc) => ChatModel.fromMap(doc.data()!)).toList();
    } catch (e) {
      throw Exception("Fetching all chats failed: $e");
    }
  }

  Future<void> updateChat(String chatId, Map<String, dynamic> data) async {
    try {
      await _firestore.collection("chats").doc(chatId).update(data);
    } catch (e) {
      throw Exception("Updating chat failed: $e");
    }
  }

  Future<void> deleteChat(String chatId) async {
    try {
      await _firestore.collection("chats").doc(chatId).delete();
    } catch (e) {
      throw Exception("Deleting chat failed: $e");
    }
  }

  // =================== Messages ===================

  Future<void> sendMessage(String chatId, Map<String, dynamic> messageData) async {
    try {
      await _firestore
          .collection("chats")
          .doc(chatId)
          .collection("messages")
          .add(messageData);

      // تحديث آخر رسالة ووقت آخر رسالة في Chat
      await _firestore.collection("chats").doc(chatId).update({
        'lastMessage': messageData['content'],
        'lastMessageTime': messageData['time'],
      });
    } catch (e) {
      throw Exception("Sending message failed: $e");
    }
  }

  Future<List<Map<String, dynamic>>> getMessages(String chatId) async {
    try {
      final snapshot = await _firestore
          .collection("chats")
          .doc(chatId)
          .collection("messages")
          .orderBy('time', descending: false)
          .get();
      return snapshot.docs.map((doc) => doc.data()).toList();
    } catch (e) {
      throw Exception("Fetching messages failed: $e");
    }
  }
}
