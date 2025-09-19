import 'package:flutter/material.dart';
import 'package:signlang_translation/controller/user_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  var userId;
  @override
  void initState() {
    super.initState();
    _navegatehome();
  }

  _navegatehome() async {
    await Future.delayed(const Duration(milliseconds: 1500), () {});
    UserController.instance.checkLoggedInUser().then((id) {
      setState(() {
        userId = id;
        print(userId);
        if (userId == 0) {
          // User is not logged in, navigate to create-account screen
          Navigator.of(context).pushReplacementNamed('onboarding');
        } else {
          Navigator.of(context).pushReplacementNamed('base');
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/logo.png',
            ),
          ],
        ),
      ),
    );
  }
}
