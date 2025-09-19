import 'package:flutter/material.dart';
import 'package:signlang_translation/core/constant/color.dart';

import 'package:signlang_translation/view/widget/text_widget.dart';

class CustomButton extends StatelessWidget {
  final String data;
  final void Function()? onPressed;

  const CustomButton({super.key, required this.data, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: MaterialButton(
        onPressed: onPressed,
        child: Container(
            padding: EdgeInsets.symmetric(horizontal: 100, vertical: 15),
            decoration: BoxDecoration(
                color: AppColor.mainColor,
                borderRadius: BorderRadius.circular(15)),
            child: TextWidget(
              data: data,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontColor: Colors.white,
            )),
      ),
    );
  }
}
