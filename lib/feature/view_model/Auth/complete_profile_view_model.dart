import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:whatsapp_demo/feature/models/user_model.dart';
import 'package:whatsapp_demo/util/shared_pref_helper.dart';

import '../../../network/Firebase/Fcm/fcm_service.dart';
import '../../../network/Firebase/Firestore/firestore_service.dart';
import '../../../network/Firebase/Storage/storage_service.dart';
import '../../../util/app_shaerd_data.dart';
import '../../../util/app_strings.dart';
import '../../view/AppWidgets/loading_dialog.dart';
import '../../view/Auth/SigninScreen/widgets/info_dialog.dart';
import '../../view/Home/BNBScreen/binding/bnb_binding.dart';
import '../../view/Home/BNBScreen/bnb_screen.dart';
import '../../view/Home/ChatListScreen/chat_list_screen.dart';

class CompleteProfileViewModel extends GetxController{

  TextEditingController nameController = TextEditingController();

  final StorageService _storageService = StorageService();

  final FirestoreService _firestoreService = FirestoreService();

  final ImagePicker _picker = ImagePicker();
  XFile? _selectedImage;
  File? image;
  String? imageUrl;

  XFile? get selectedImage => _selectedImage;

  final FCMService _fcmService = FCMService();
  String? fcmToken;

  getFcmToken() async {
    fcmToken = await _fcmService.getToken();
    if(fcmToken != null){
      SharedPrefHelper.saveFcmToken(fcmToken!);
    }
  }

  Future<void> pickImage() async {
    final XFile? file =
    await _picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      image = File(file.path);
      _selectedImage = file;
      update();
    }
  }

  void clearImage() {
    _selectedImage = null;
    update();
  }

  addUser() async {
    try {
      showAnimatedDialog(LoadingDialog(),isDismissible: false);
      await getFcmToken();
      String uid = SharedPrefHelper.getUid() ?? '';
      String phone = SharedPrefHelper.getPhone() ?? '';
      String fcmToken = SharedPrefHelper.getFcmToken() ?? '';
      String name = nameController.text.trim();
      String? userImage = image!= null ? (await uploadImageToFireBase() ): null;
      UserModel user = UserModel(
          uid: uid,
          phone: phone,
          name: name,
          photoUrl: userImage,
          fcmToken: fcmToken,
          lastSeen: DateTime.now(),
          isOnline: true,
      );

      await createUser(user).then((onValue) async {
        if(onValue){
          await SharedPrefHelper.saveName(name);
          await SharedPrefHelper.saveImage(userImage ?? '');
          await SharedPrefHelper.setUserData(jsonEncode(user.toMap()));
          Get.back();
          Get.offAll(() => const BnbScreen() , binding: BnbBinding());
        }else{
          Get.back();
          showAnimatedDialog(InfoDialog(message: AppStrings.invalidData,));
        }
      });
    } on Exception catch (e) {
      // TODO
      log("addUser e : $e");
      Get.back();
      showAnimatedDialog(InfoDialog(message: AppStrings.invalidData,));
    }
  }

  Future<bool> createUser(UserModel user) async {
    try{
      await _firestoreService.createUser(user);
      return true;
    }catch(e){
      return false;
    }
  }

  Future<String?> uploadImageToFireBase() async {
    String uid = SharedPrefHelper.getUid() ?? '';
    String? imageUrl = await _storageService.uploadUserImage(uid, image!);
    return imageUrl;
  }

}