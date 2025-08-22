import 'package:get/get.dart';

import '../../../../view_model/Auth/signin_view_model.dart';


class SigninBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SigninViewModel());
  }

}