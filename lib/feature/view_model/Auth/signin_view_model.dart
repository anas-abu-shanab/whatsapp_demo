import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp_demo/feature/models/country_model.dart';
import 'package:whatsapp_demo/util/app_strings.dart';
import 'package:whatsapp_demo/util/managers/assets_manager.dart';

import '../../../network/Firebase/Auth/auth_service.dart';
import '../../../util/app_shaerd_data.dart';
import '../../../util/shared_pref_helper.dart';
import '../../view/AppWidgets/loading_dialog.dart';
import '../../view/Auth/CompleteProfileScreen/binding/complete_profile_binding.dart';
import '../../view/Auth/CompleteProfileScreen/complete_profile_screen.dart';
import '../../view/Auth/SigninScreen/widgets/info_dialog.dart';
import '../../view/Auth/VerificationScreen/verification_screen.dart';

class SigninViewModel extends GetxController{

  List<CountryModel> countryList = [
    CountryModel(flag: AppMedia.palestine, name: AppStrings.palestine, prefix: "970"),
    CountryModel(flag: AppMedia.egypt, name: AppStrings.egypt, prefix: "20"),
    CountryModel(flag: AppMedia.qatar, name: AppStrings.qatar, prefix: "974"),
    CountryModel(flag: AppMedia.united_arab_emirates, name: AppStrings.unitedArabEmirates, prefix: "971"),
    CountryModel(flag: AppMedia.kuwait, name: AppStrings.kuwait, prefix: "965"),
    CountryModel(flag: AppMedia.germany, name: AppStrings.germany, prefix: "49"),
    CountryModel(flag: AppMedia.italy, name: AppStrings.italy, prefix: "39"),
    CountryModel(flag: AppMedia.united_kingdom, name: AppStrings.unitedKingdom, prefix: "44"),
    CountryModel(flag: AppMedia.united_states_of_america, name: AppStrings.unitedStatesOfAmerica, prefix: "1"),
  ];


  CountryModel? selectedCountry;
  TextEditingController countryController = TextEditingController(text: AppStrings.choseCountry);
  TextEditingController countryCodeController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();

  FocusNode countryCodeFocusNode = FocusNode();
  FocusNode phoneNumberFocusNode = FocusNode();

  final AuthService _authService = AuthService();
  String? userId;
  UserCredential? user;
  bool isVerificationLoading = false;
  bool isSendingCode = false;

  changeSelectedCountry(CountryModel country){
    selectedCountry = country;
    countryController.text = country.name;
    countryCodeController.text = country.prefix;
    goToNextTextField();
    update();
    update();
  }

  goToNextTextField(){
    FocusScope.of(Get.context!).requestFocus(phoneNumberFocusNode);
  }
  onCountryCodeChange(String text) {
    if(text.isNotEmpty){
      final match = countryList.firstWhereOrNull(
            (country) => country.prefix == text,
      );

      if (match != null) {
        selectedCountry = match;
        countryController.text = match.name;
        goToNextTextField();
        update();
      } else {
        countryController.text = AppStrings.invalidCountryCode;
        selectedCountry = null;
        update();
      }
    }else{
      countryController.text = AppStrings.choseCountry;
      selectedCountry = null;
      update();
    }
  }

  bool validateData() {
    if (countryCodeController.text.trim().isEmpty) {
      return false;
    }

    if (selectedCountry == null) {
      return false;
    }


    String phone = phoneNumberController.text.trim();
    if (phone.isEmpty) {
      return false;
    }

    if (!GetUtils.isNumericOnly(phone)) {
      return false;
    }

    if (phone.length < 6 || phone.length > 10) {
      return false;
    }

    return true;
  }

  TextEditingController codeController = TextEditingController();

  // sendVerificationCode() async {
  //   String phoneNumber = "+${countryCodeController.text}${phoneNumberController.text}";
  //   isSendingCode = true;
  //   update();
  //   userId = await _authService.signInWithPhone(phoneNumber);
  //   if(userId!= null){
  //     log("userId : ${userId.toString()}");
  //     isSendingCode = false;
  //     update();
  //   }else{
  //     log("userId is null");
  //     isSendingCode = false;
  //     update();
  //   }
  // }

  Future<void> sendVerificationCode(BuildContext context) async {
    String phoneNumber = "+${countryCodeController.text}${phoneNumberController.text}";

    showAnimatedDialog(LoadingDialog(),isDismissible: false);

    try {
      userId = await _authService.signInWithPhone(phoneNumber);

      Get.back();

      if (userId != null) {
        log("userId : ${userId.toString()}");

        Get.to(()=> VerificationScreen());
      } else {
        showAnimatedDialog(InfoDialog(message: AppStrings.invalidData,));
      }
    } catch (e) {
      showAnimatedDialog(InfoDialog(message: AppStrings.invalidData,));
    }
  }


  checkVerificationCode() async {
    showAnimatedDialog(LoadingDialog(),isDismissible: false);
    user = await _authService.verifyCode(verificationId: userId ?? "", smsCode: codeController.text.trim());
    if(user!= null){
      Get.back();
      await SharedPrefHelper.saveUid(user!.user!.uid);
      await SharedPrefHelper.savePhone(user!.user!.phoneNumber!);
      Get.to(()=> CompleteProfileScreen(),binding: CompleteProfileBinding());
    }else{
      Get.back();
      showAnimatedDialog(InfoDialog(message: AppStrings.invalidData,));
    }
  }



  codeAuth({required String verificationId, required String smsCode}) async {
    user = await _authService.verifyCode(verificationId: '', smsCode: '');
  }

}