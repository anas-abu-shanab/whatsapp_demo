import 'package:get/get.dart';

import '../../../../view_model/Home/bnb_view_model.dart';
import '../../../../view_model/Home/home_list_view_model.dart';


class BnbBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BnbViewModel());
    Get.lazyPut(() => HomeListViewModel());
  }

}