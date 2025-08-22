import 'package:get/get.dart';
import '../../../feature/models/chat_model.dart';
import '../../../feature/models/user_model.dart';
import '../../../network/Firebase/Firestore/firestore_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomeListViewModel extends GetxController {
  final FirestoreService _firestoreService = FirestoreService();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;


  List<ChatModel> chats = [];
  List<UserModel> users = [];
  late UserModel currentUser;

  Map<String, Map<String, dynamic>> usersCache = {};

  Future<Map<String, dynamic>?> fetchUserData(String userId) async {
    // لو البيانات موجودة في الكاش نرجعها مباشرة
    if (usersCache.containsKey(userId)) {
      return usersCache[userId];
    }

    try {
      final doc = await _firestore.collection("users").doc(userId).get();
      if (doc.exists) {
        final data = doc.data()!;
        usersCache[userId] = data;
        return data;
      }
    } catch (e) {
      print("⚠️ خطأ أثناء جلب بيانات المستخدم ($userId): $e");
    }
    return null;
  }

  Future<void> fetchUsers() async {
    try {
      users = await _firestoreService.getAllUsers();
      update();
    } catch (e) {
      print("Error fetching users: $e");
    }
  }

  Future<void> fetchChats() async {
    try {
      chats = await _firestoreService.getAllChats();
      update();
    } catch (e) {
      print("Error fetching chats: $e");
    }
  }

  Stream<List<ChatModel>> getUserChats(String userId) {
    return _firestore
        .collection("chats")
        .where("participantsUids", arrayContains: userId) // ⬅️ صار يبحث بالـ UIDs
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => ChatModel.fromMap(doc.data()))
        .toList());
  }



  UserModel? getUserById(String uid) {
    try {
      return users.firstWhere((u) => u.uid == uid);
    } catch (_) {
      return null;
    }
  }

  Future<void> sendMessage(String chatId, Map<String, dynamic> messageData) async {
    await _firestoreService.sendMessage(chatId, messageData);
    await fetchChats(); // إعادة تحميل المحادثات بعد إرسال الرسالة
  }

  Future<void> addChat(ChatModel chat) async {
    await _firestoreService.createChat(chat);
    chats.insert(0, chat);
    update();
  }

  Future<void> deleteChat(String chatId) async {
    await _firestoreService.deleteChat(chatId);
    chats.removeWhere((c) => c.id == chatId);
    update();
  }
}
