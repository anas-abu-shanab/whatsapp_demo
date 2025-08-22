class UserModel {
  final String uid;
  final String phone;
  final String? name;
  final String? photoUrl;
  final String? about;
  final DateTime lastSeen;
  final bool isOnline;
  String? fcmToken;

  UserModel({
    required this.uid,
    required this.phone,
    this.name,
    this.photoUrl,
    this.about,
    required this.lastSeen,
    required this.isOnline,
    this.fcmToken,
  });

  updateFcmToken(String fcm){
    fcmToken = fcm;
  }

  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "phone": phone,
      "name": name,
      "photoUrl": photoUrl,
      "about": about,
      "lastSeen": lastSeen.millisecondsSinceEpoch,
      "isOnline": isOnline,
      "fcmToken": fcmToken,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map["uid"],
      phone: map["phone"],
      name: map["name"],
      photoUrl: map["photoUrl"],
      about: map["about"],
      lastSeen: DateTime.fromMillisecondsSinceEpoch(map["lastSeen"]),
      isOnline: map["isOnline"] ?? false,
      fcmToken: map["fcmToken"],
    );
  }
}
