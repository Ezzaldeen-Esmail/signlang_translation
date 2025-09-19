import 'package:flutter/material.dart';
import 'package:signlang_translation/view/screen/about_us.dart';
import 'package:signlang_translation/view/screen/api_setting.dart';
import 'package:signlang_translation/view/screen/classes.dart';
import 'package:signlang_translation/view/screen/classify_page.dart';
// import 'package:signlang_translation/view/screen/text_to_speech.dart';
import 'package:signlang_translation/view/screen/home.dart';
import 'package:signlang_translation/view/screen/login.dart';
import 'package:signlang_translation/view/screen/onboarding.dart';
import 'package:signlang_translation/view/screen/splash.dart';
import 'package:signlang_translation/view/screen/create_account.dart';
import 'view/screen/base.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ترجمة لغة الاشارة اليمنية ',
      theme: ThemeData(
        fontFamily: 'cairo',
      ),
      routes: {
        'base': (context) => const BaseScreen(),
        'home': (context) => const HomeScreen(),
        // 'matching_fuzzy': (context) => const MatchScoreScreen(),
        'aboutus': (context) => const AboutUsScreen(),
        'onboarding': (context) => OnboardingScreen(),
        'login': (context) => const LoginScreen(),
        'classify': (context) => const ClassifyPage(),
        'create_account': (context) => const CreateAccountScreen(),
        'classes': (context) => const ClassesScreen(),
        'splash': (context) => const SplashScreen(),
        'api_setting': (context) => const ApiSettingsPage(),
      },
      home: SplashScreen(),
    );
  }
}
