import 'package:flutter/material.dart';
import 'package:signlang_translation/core/constant/color.dart';

class CustomTextField extends StatelessWidget {
  CustomTextField(
      {super.key,
      required this.hintText,
      required this.labelText,
      required this.controller,
      this.width,
      this.height,
      this.validator,
      this.isEmailField = false});

  final String hintText;
  final String labelText;
  final TextEditingController controller;
  double? width;
  double? height;
  final bool? isEmailField;

  // validator: (value) {
  final String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? MediaQuery.of(context).size.width * 0.9,
      height: height ?? 70,
      child: TextFormField(
        validator: validator,
        style: const TextStyle(
          color: Colors.black,
        ),
        controller: controller,
        keyboardType: (isEmailField == true)
            ? TextInputType.emailAddress
            : TextInputType.text,
        decoration: InputDecoration(
          labelStyle: const TextStyle(color: Colors.black, fontSize: 20),
          hintStyle: const TextStyle(color: Colors.black, fontSize: 12),
          labelText: labelText,
          hintText: hintText,
          filled: true,
          fillColor: Colors.white,
          focusColor: AppColor.primaryColor,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:
                const BorderSide(color: AppColor.primaryColor, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:
                const BorderSide(color: AppColor.primaryColor, width: 2),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:
                const BorderSide(color: AppColor.primaryColor, width: 2),
          ),
        ),
      ),
    );
  }
}

class PasswordTextField extends StatefulWidget {
  PasswordTextField(
      {super.key,
      required this.hintText,
      required this.labelText,
      required this.controller,
      this.width,
      this.height,
      this.validator});

  final String hintText;
  final String labelText;
  bool _obscureText = true;
  final TextEditingController controller;
  double? width;
  double? height;

  // validator: (value) {
  final String? Function(String?)? validator;

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width ?? MediaQuery.of(context).size.width * 0.9,
      height: widget.height ?? 70,
      child: TextFormField(
        obscureText: widget._obscureText,
        validator: widget.validator,
        style: const TextStyle(
          color: Colors.black,
        ),
        controller: widget.controller,
        decoration: InputDecoration(
          suffixIcon: IconButton(
            onPressed: () {
              setState(() {
                widget._obscureText = !widget._obscureText;
              });
            },
            icon: widget._obscureText
                ? const Icon(
                    Icons.visibility_off,
                    color: Colors.black,
                  )
                : const Icon(
                    Icons.visibility,
                    color: Colors.black,
                  ),
          ),
          labelStyle: const TextStyle(color: Colors.black),
          hintStyle: const TextStyle(color: Colors.black),
          labelText: widget.labelText,
          hintText: widget.hintText,
          filled: true,
          fillColor: Colors.white,
          focusColor: AppColor.primaryColor,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:
                const BorderSide(color: AppColor.primaryColor, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:
                const BorderSide(color: AppColor.primaryColor, width: 2),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:
                const BorderSide(color: AppColor.primaryColor, width: 2),
          ),
        ),
      ),
    );
  }
}
