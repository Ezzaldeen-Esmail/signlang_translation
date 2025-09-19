import 'package:flutter/material.dart';
import 'package:signlang_translation/controller/user_controller.dart';
import 'package:signlang_translation/core/constant/color.dart';

class SideBar extends StatelessWidget {
  const SideBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        textDirection: TextDirection.rtl,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // logo

          // home and about buttons
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const DrawerHeader(
                child: Icon(
                  Icons.sign_language,
                  size: 70,
                  color: AppColor.mainColor,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  onTap: () {
                    Navigator.of(context).pushNamed('base');
                  },
                  leading: const Icon(
                    Icons.home,
                    color: AppColor.mainColor,
                  ),
                  title: const Text(
                    'الـرئيســية',
                    style: TextStyle(color: AppColor.mainColor),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  onTap: () {
                    Navigator.of(context).pushNamed('classes');
                  },
                  leading: const Icon(
                    Icons.sign_language_outlined,
                    color: AppColor.mainColor,
                  ),
                  title: const Text(
                    'تصفح الإشارات المتوفرة',
                    style: TextStyle(color: AppColor.mainColor),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  onTap: () {
                    Navigator.of(context).pushNamed('aboutus');
                  },
                  leading: const Icon(
                    Icons.info,
                    color: AppColor.mainColor,
                  ),
                  title: const Text(
                    'من نحن',
                    style: TextStyle(color: AppColor.mainColor),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: ListTile(
                  onTap: () {
                    Navigator.of(context).pushNamed('api_setting');
                  },
                  leading: const Icon(
                    Icons.settings_input_antenna_rounded,
                    color: AppColor.mainColor,
                  ),
                  title: const Text(
                    'اعدادات الاتصال',
                    style: TextStyle(color: AppColor.mainColor),
                  ),
                ),
              ),
            ],
          ),

          // logout button
          Padding(
            padding: const EdgeInsets.only(left: 25.0, bottom: 25.0),
            child: ListTile(
              onTap: () async {
                await Future.delayed(const Duration(milliseconds: 500), () {});
                UserController.instance.logout();
                // User is not logged in, navigate to create-account screen
                Navigator.of(context).pushReplacementNamed('splash');
              },
              leading: const Icon(
                Icons.logout_outlined,
                color: AppColor.mainColor,
              ),
              title: const Text(
                'تسجـيل الخــروج',
                style: TextStyle(color: AppColor.mainColor),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
