import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'app_color.dart';

class DismissKeyboard extends StatelessWidget {
  final Widget? child;

  const DismissKeyboard({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    // screenUtil(context);
    return GestureDetector(
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus &&
            currentFocus.focusedChild != null) {
          FocusManager.instance.primaryFocus?.unfocus();
        }
      },
      child: child,
    );
  }
}

showPopupMenu(Widget dialog) {
  showModalBottomSheet(
    context: Get.context!,
    isScrollControlled: true,
    backgroundColor: AppColors.transparent,
    // barrierDismissible: true,
    builder: (BuildContext context) {
      return Material(
          type: MaterialType.transparency,
          color: Colors.transparent,
          child: dialog);
    },
  );
}

showAnimatedDialog(Widget dialog , {bool isDismissible = true}) {
  showDialog(
    context: Get.context!,
    barrierDismissible: isDismissible,
    builder: (BuildContext context) {
      return Material(
          type: MaterialType.transparency,
          color: Colors.transparent,
          child: dialog);
    },
  );
}

String generateChatId(String user1, String user2) {
  return user1.hashCode <= user2.hashCode
      ? "${user1}_$user2"
      : "${user2}_$user1";
}

Future<String> getOrCreateChat(String currentUserId, String otherUserId) async {
  final chatId = generateChatId(currentUserId, otherUserId);
  if(chatId.isEmpty || chatId == '' ){

  }
  return chatId;
}


String formatChatDateTime(DateTime dateTime) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final yesterday = today.subtract(const Duration(days: 1));
  final dateOnly = DateTime(dateTime.year, dateTime.month, dateTime.day);

  if (dateOnly == today) {
    int hour = dateTime.hour;
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'م' : 'ص';

    if (hour == 0) hour = 12;
    else if (hour > 12) hour -= 12;

    return "$hour:$minute $period";
  } else if (dateOnly == yesterday) {
    return "أمس";
  } else {
    return "${dateTime.day}/${dateTime.month}/${dateTime.year}";
  }
}

