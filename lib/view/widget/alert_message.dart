import 'package:flutter/material.dart';
import 'package:signlang_translation/core/constant/color.dart';

class MessageAlert extends StatelessWidget {
  final String? title;
  final String? content;
  final Icon? icon;
  const MessageAlert({super.key, required this.title, required this.content, required this.icon});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Directionality(
        textDirection: TextDirection.rtl,
        child: Text(
          content!,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColor.mainColor,fontWeight: FontWeight.bold,fontSize: 20),
        ),

      ),
      title: Text(title!,style: TextStyle(color: AppColor.mainColor,fontSize: 20),),
      icon: icon ,
      backgroundColor: Colors.white,
    );
  }
}
