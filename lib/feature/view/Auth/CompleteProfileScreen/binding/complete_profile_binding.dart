import 'package:get/get.dart';

import '../../../../view_model/Auth/complete_profile_view_model.dart';


class CompleteProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CompleteProfileViewModel());
  }

}