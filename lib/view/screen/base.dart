import 'package:flutter/material.dart';
import 'package:signlang_translation/view/screen/classify_page.dart';
import 'package:signlang_translation/view/screen/home.dart';
// ignore: depend_on_referenced_packages
import 'package:signlang_translation/core/constant/color.dart';
import 'package:signlang_translation/view/widget/sidebar.dart';
import 'package:signlang_translation/view/screen/matching_fuzzy.dart';

class BaseScreen extends StatefulWidget {
  const BaseScreen({super.key});

  @override
  State<BaseScreen> createState() => _BaseScreenState();
}

class _BaseScreenState extends State<BaseScreen> {
  int currentPage = 0;

  List<Widget> selectedPage = [
    const HomeScreen(),
    const ClassifyPage(),
    const MatchScoreScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          selectedItemColor: AppColor.mainColor,
          unselectedItemColor: AppColor.primaryColor,
          onTap: (val) {
            setState(() {
              currentPage = val;
            });
          },
          currentIndex: currentPage,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئيسية"),
            BottomNavigationBarItem(
                icon: Icon(Icons.sign_language), label: "ترجمة صورة الاشارة"),
            BottomNavigationBarItem(icon: Icon(Icons.mark_unread_chat_alt), label: "الكلمات"),
          ],
        ),
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'تطبيق ترجمة لغة الاشارة اليمنة',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: AppColor.mainColor,
          // appber button
          leading: Builder(
            builder: (context) => IconButton(
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
              icon: const Padding(
                padding: EdgeInsets.only(left: 12.0),
                child: Icon(
                  Icons.menu,
                  color: Colors.white,
                  size: 30,
                ),
              ),
            ),
          ),
        ),
        drawer: const SideBar(),
        body: selectedPage[currentPage],
      ),
    );
  }
}
