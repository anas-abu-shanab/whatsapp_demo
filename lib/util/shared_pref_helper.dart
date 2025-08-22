import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:whatsapp_demo/feature/models/user_model.dart';

class SharedPrefHelper {
  static SharedPreferences? _prefs;

  /// مفتاح uid
  static const String _keyUid = "uid";

  static const String _keyPhone = "phone";

  static const String _keyFcmToken = "fcmToken";

  static const String userDataKey = "user";

  static const String roomIdKey = "roomId";
  /// مفتاح الاسم
  static const String _keyName = "name";
  /// مفتاح الصورة
  static const String _keyImage = "image";

  /// التهيئة (يجب استدعاؤها في main قبل تشغيل التطبيق)
  static Future init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  /// حفظ uid فقط
  static Future saveUid(String uid) async {
    await _prefs?.setString(_keyUid, uid);
  }

  /// استرجاع uid
  static String? getUid() {
    return _prefs?.getString(_keyUid);
  }

  static Future savePhone(String uid) async {
    await _prefs?.setString(_keyPhone, uid);
  }

  static String? getPhone() {
    return _prefs?.getString(_keyPhone);
  }

  static Future saveRoomId(String roomId) async {
    await _prefs?.setString(roomIdKey, roomId);
  }

  static String? getRoomId() {
    return _prefs?.getString(roomIdKey);
  }

  static Future saveFcmToken(String uid) async {
    await _prefs?.setString(_keyFcmToken, uid);
  }

  static String? getFcmToken() {
    return _prefs?.getString(_keyFcmToken);
  }

  /// حفظ الاسم
  static Future saveName(String name) async {
    await _prefs?.setString(_keyName, name);
  }

  /// استرجاع الاسم
  static String? getName() {
    return _prefs?.getString(_keyName);
  }

  /// حفظ رابط الصورة
  static Future saveImage(String imageUrl) async {
    await _prefs?.setString(_keyImage, imageUrl);
  }

  /// استرجاع رابط الصورة
  static String? getImage() {
    return _prefs?.getString(_keyImage);
  }

  /// التحقق إذا كان المستخدم أكمل بياناته
  static bool isProfileCompleted() {
    final name = getName();
    final image = getImage();
    return name != null && name.isNotEmpty && image != null && image.isNotEmpty;
  }

  static setUserData(String userData) {
    _prefs?.setString(userDataKey, userData);
  }

  static UserModel getUserData() {
    try {
      var string = _prefs?.getString(userDataKey);
      var decode = json.decode(string??'');
      return UserModel.fromMap(decode,);
    } catch (e) {
      return UserModel.fromMap({});
    }
  }


  /// تسجيل خروج (مسح كل البيانات)
  static Future logout() async {
    await _prefs?.clear();
  }
}
