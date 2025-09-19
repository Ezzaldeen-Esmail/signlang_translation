import 'package:flutter/material.dart';

class TextWidget extends StatelessWidget {
  final String? data;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? fontColor;
  const TextWidget(
      {super.key, this.data, this.fontSize, this.fontWeight, this.fontColor});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        child: Text(
          data!,
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: fontSize, fontWeight: fontWeight, color: fontColor),
        ),
      ),
    );
  }
}
