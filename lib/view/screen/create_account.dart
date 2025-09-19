import 'package:flutter/material.dart';

import 'package:signlang_translation/controller/user_controller.dart';
import 'package:signlang_translation/core/constant/color.dart';
import 'package:signlang_translation/view/widget/alert_message.dart';
import 'package:signlang_translation/view/widget/button_widget.dart';
import 'package:signlang_translation/view/widget/text_feild.dart';
import 'package:signlang_translation/utilities/validator.dart';
import 'package:signlang_translation/model/user_model.dart';

import 'package:signlang_translation/view/screen/login.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  _CreateAccountScreenState createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/logo.png',
                    ),
                    const Icon(
                      Icons.person,
                      size: 90.0,
                      color: AppColor.mainColor,
                    ),
                    const SizedBox(width: 16.0),
                    const Text(
                      'إنشاء حساب',
                      style: TextStyle(
                        fontSize: 24.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                    CustomTextField(
                      controller: _usernameController,
                      hintText: "ادخل اسم المستخدم",
                      labelText: "اسم المستخدم",
                      validator: (value) {
                        return Validator.validator.usernameValidator(value);
                      },
                    ),
                    const SizedBox(height: 16.0),
                    CustomTextField(
                      controller: _emailController,
                      hintText: "ادخل الايميل",
                      labelText: "الايميل",
                      isEmailField: true,
                      validator: (value) {
                        return Validator.validator.emailValidator(value);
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
                      data: 'إنشاء حـساب ',
                      onPressed: ()  {
                        if (_formKey.currentState!.validate()) {
                          final user = User(
                            username: _usernameController.text,
                            email: _emailController.text,
                            password: _passwordController.text,
                          );
                          UserController.instance.createUserAccount(user).then((insertedUserId) {
                            if (insertedUserId > 0) {
                            // Query successful
                              print("User account created successfully with ID: $insertedUserId");
                              showDialog(
                                context: context,
                                builder: (context) => const MessageAlert(
                                  title: "اشعار",
                                  content: "تم انشاء الحساب بنجاح  ",
                                  icon: Icon(
                                    Icons.done_outline_rounded,
                                    size: 70,
                                    color: AppColor.mainColor,
                                  ),
                                ),
                              );
                              Navigator.of(context).pushReplacementNamed('login');

                            } else {
                            // Query failed
                              showDialog(
                                context: context,
                                builder: (context) => const MessageAlert(
                                  title: "تنبية",
                                  content: "خطأ في انشاء الحساب، حاول مرة اخرى... ",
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
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("لدي حساب بالفعل !"),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                    builder: (context) => const LoginScreen()));
                            // Navigator.pushNamed(context, 'login');
                          },
                          child: const Text('تسجيل الدخول',style: TextStyle(color: AppColor.primaryColor),),
                        ),
                      ],
                    ),
                  ]),
            ),
          ),
        ),
      ),
    );
  }
}
