import 'package:flutter/material.dart';

import 'package:signlang_translation/controller/user_controller.dart';
import 'package:signlang_translation/core/constant/color.dart';
import 'package:signlang_translation/utilities/validator.dart';
import 'package:signlang_translation/view/screen/create_account.dart';
import 'package:signlang_translation/view/widget/button_widget.dart';
import 'package:signlang_translation/view/widget/text_feild.dart';
import 'package:signlang_translation/view/widget/alert_message.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        // backgroundColor: AppColor.mainColor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Form(
            key: _formkey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/logo.png',
                  ),
                  const SizedBox(width: 20.0),
                  const Icon(
                    Icons.person,
                    size: 90.0,
                    color: AppColor.mainColor,
                  ),
                  const SizedBox(width: 16.0),
                  const Text(
                    'تسجيل الدخول',
                    style: TextStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  CustomTextField(
                    controller: _usernameController,
                    hintText: "ادخل اسم المستخدم",
                    labelText: "اسم المستخدم",
                    validator: (value) {
                      return Validator.validator.usernameValidator(value);
                    },
                  ),
                  const SizedBox(height: 16.0),
                  PasswordTextField(
                    controller: _passwordController,
                    hintText: "ادخل كلمة المرور",
                    labelText: "كلمة المرور",
                    validator: (value) {
                      return Validator.validator.passwordValidator(value);
                    },
                  ),
                  const SizedBox(height: 24.0),
                  CustomButton(
                      data: 'دخول',
                      onPressed: () {
                        if (_formkey.currentState!.validate()) {
                          UserController.instance
                              .login(_usernameController.text,
                                  _passwordController.text)
                              .then((logedInUser) {
                            if (logedInUser.isNotEmpty) {
                              final user = logedInUser.first;

                              UserController.instance
                                  .saveLoggedInUser(user['id'] as int);
                              Navigator.of(context)
                                  .pushReplacementNamed('base');
                            } else {
                              showDialog(
                                context: context,
                                builder: (context) => const MessageAlert(
                                  title: "تنبية",
                                  content:
                                      "اسم المستخدم او كلمة المرور غير صحيح ... ",
                                  icon: Icon(
                                    Icons.error,
                                    size: 70,
                                    color: AppColor.mainColor,
                                  ),
                                ),
                              );
                            }
                          });
                        }
                        // ignore: use_build_context_synchronously
                      }),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacement(MaterialPageRoute(
                          builder: (context) => const CreateAccountScreen()));
                    },
                    child: const Text(
                      'ليس لدي حساب  !',
                      style: TextStyle(color: AppColor.primaryColor),
                      textDirection: TextDirection.rtl,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
