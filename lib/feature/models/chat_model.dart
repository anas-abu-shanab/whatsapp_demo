import 'message_model.dart';

class ChatModel implements Comparable<ChatModel> {
  final String id;
  final bool isGroup;
  final String? name;
  final String? photoUrl;
  final List<Map<String, dynamic>> participants;
  final MessageModel? lastMessage;
  final Map<String, int> unreadCount;

  ChatModel({
    required this.id,
    required this.isGroup,
    this.name,
    this.photoUrl,
    required this.participants,
    this.lastMessage,
    required this.unreadCount,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "isGroup": isGroup,
      "name": name,
      "photoUrl": photoUrl,
      "participants": participants,
      "lastMessage": lastMessage?.toMap(),
      "unreadCount": unreadCount,
    };
  }

  factory ChatModel.fromMap(Map<String, dynamic> map) {
    try {
      return ChatModel(
        id: map["id"] ?? "",
        isGroup: map["isGroup"] ?? false,
        name: map["name"],
        photoUrl: map["photoUrl"],
        participants: List<Map<String, dynamic>>.from(map["participants"] ?? []),
        lastMessage: map["lastMessage"] != null
            ? MessageModel.fromMap(
          Map<String, dynamic>.from(map["lastMessage"]),
          map["lastMessage"]["id"] ?? "",
        )
            : null,
        unreadCount: map["unreadCount"] != null
            ? Map<String, int>.from(map["unreadCount"])
            : {},
      );
    } catch (e, stack) {
      print("⚠️ خطأ في ChatModel.fromMap: $e");
      print(stack);
      return ChatModel(
        id: map["id"] ?? "",
        isGroup: map["isGroup"] ?? false,
        name: map["name"],
        photoUrl: map["photoUrl"],
        participants: [],
        lastMessage: null,
        unreadCount: {},
      );
    }
  }

  String getChatName(String currentUserId) {
    if (isGroup) {
      return name ?? "مجموعة";
    } else {
      final otherUser = participants.firstWhere(
            (p) => p["uid"] != currentUserId,
        orElse: () => {},
      );
      if (otherUser.isEmpty) return "مستخدم";
      return otherUser["name"] ?? "مستخدم";
    }
  }

  String? getChatPhoto(String currentUserId) {
    if (isGroup) {
      return photoUrl;
    } else {
      final otherUser = participants.firstWhere(
            (p) => p["uid"] != currentUserId,
        orElse: () => {},
      );
      if (otherUser.isEmpty) return null;
      return otherUser["photoUrl"];
    }
  }

  /// مقارنة حسب تاريخ آخر رسالة (الأحدث أولاً)
  @override
  int compareTo(ChatModel other) {
    final thisTime = lastMessage?.sentAt ?? DateTime.fromMillisecondsSinceEpoch(0);
    final otherTime = other.lastMessage?.sentAt ?? DateTime.fromMillisecondsSinceEpoch(0);
    return otherTime.compareTo(thisTime); // الأحدث أولاً
  }
}
