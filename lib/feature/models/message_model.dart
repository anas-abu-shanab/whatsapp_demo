enum MessageStatus { sending, sent, delivered, seen, failed }
enum MessageType { text, image, video, audio, file }

class MessageModel {
  final String id;
  final String senderId;
  final String? text;
  final MessageType type;
  final DateTime sentAt;
  final MessageStatus status;

  MessageModel({
    required this.id,
    required this.senderId,
    this.text,
    required this.type,
    required this.sentAt,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      "senderId": senderId,
      "text": text,
      "type": type.name,
      "timestamp": sentAt.millisecondsSinceEpoch,
      "status": status.name,
    };
  }

  factory MessageModel.fromMap(Map<String, dynamic> map, String id) {
    return MessageModel(
      id: id,
      senderId: map["senderId"],
      text: map["text"],
      type: MessageType.values.firstWhere(
            (e) => e.name == map["type"],
        orElse: () => MessageType.text,
      ),
      sentAt: DateTime.fromMillisecondsSinceEpoch(map["timestamp"]),
      status: MessageStatus.values.firstWhere(
            (e) => e.name == map["status"],
        orElse: () => MessageStatus.sent,
      ),
    );
  }

  MessageModel copyWith({
    String? id,
    String? senderId,
    String? text,
    MessageType? type,
    DateTime? timestamp,
    MessageStatus? status,
  }) {
    return MessageModel(
      id: id ?? this.id,
      senderId: senderId ?? this.senderId,
      text: text ?? this.text,
      type: type ?? this.type,
      sentAt: timestamp ?? this.sentAt,
      status: status ?? this.status,
    );
  }
}
