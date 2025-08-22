import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp_demo/feature/models/user_model.dart';
import 'package:whatsapp_demo/feature/view/AppWidgets/custom_network_image.dart';
import 'package:whatsapp_demo/feature/view_model/Home/home_list_view_model.dart';
import 'package:whatsapp_demo/util/app_color.dart';
import 'package:whatsapp_demo/util/app_dimen.dart';
import 'package:whatsapp_demo/util/app_style.dart';
import 'package:whatsapp_demo/util/shared_pref_helper.dart';

import '../../../models/chat_model.dart';
import '../ChatRoom/chat_room.dart';

class ContactListScreen extends StatefulWidget {
  const ContactListScreen({super.key});

  @override
  State<ContactListScreen> createState() => _ContactListScreenState();
}

class _ContactListScreenState extends State<ContactListScreen> {

  HomeListViewModel homeListViewModel = Get.find<HomeListViewModel>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    homeListViewModel.fetchUsers();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeListViewModel>(
      init: homeListViewModel,
      builder: (logic) {
        return Scaffold(
          body: logic.users.length == 1
              ? Center(
            child: Text("لا يوجد جهات اتصال حتى الان",style: normalTextStyle(),)
            )
              : ListView.separated(
            itemCount: logic.users.length,
            itemBuilder: (context , i){
              String? uid = SharedPrefHelper.getUid();
              if(uid!= null && uid == logic.users[i].uid ){
                return SizedBox.shrink();
              }else{
                return ContactCardWidget(
                  user: logic.users[i],
                );
              }
            },
            separatorBuilder: (context , i){
              return SizedBox(height: 10,);
            },
          ),
        );
      }
    );
  }
}

class ContactCardWidget extends StatelessWidget {
  final UserModel? user;

  const ContactCardWidget({super.key, this.user});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Get.to(()=>ChatRoom(otherUser: user!,));
      },
      child: Container(
        color: Colors.transparent,
        padding: EdgeInsets.symmetric(horizontal: AppDimen.w20 , vertical: AppDimen.h10),
        width: double.infinity,
        child: Row(
          children: [
            ClipOval(
              child: CircleAvatar(
                radius: AppDimen.r50,
                backgroundColor: AppColors.transparent,
                child: SizedBox.expand(
                  child: CustomNetworkImage(
                    imageUrl: user?.photoUrl,
                  ),
                ),
              ),
            ),
            SizedBox(width: AppDimen.w20),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(user?.name ?? "مستخدم", style: contactNameStyle()),
                  Text(user?.phone ?? "", style: contactMessageStyle()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}



