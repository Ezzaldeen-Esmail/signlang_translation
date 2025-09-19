import 'package:flutter/material.dart';
import 'package:signlang_translation/core/constant/color.dart';
import 'package:signlang_translation/view/widget/sidebar.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'تطبيق ترجمة لغة الاشارة السعودية',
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
        body: const Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Meet Our Team',
                style: TextStyle(
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16.0),
              PersonCard(
                name: 'Haneen Ibrahim',
                email: 'HaneenIbrahim@gmail.com',
              ),
              SizedBox(height: 16.0),
              PersonCard(
                name: 'Ruba Mousa Khamaj ',
                email: 'RubaMousaKhamaj@gmail.com',
              ),
              SizedBox(height: 16.0),
              PersonCard(
                name: 'Nawal Hassan Almalki',
                email: 'NawalHassanAlmalki@gmail.com',
              ),
              SizedBox(height: 16.0),
              PersonCard(
                name: 'Rahaf Ismael Alharbi',
                email: 'RahafIsmaelAlharbi@gmail.com',
              ),
            ],
          ),
        ),
        drawer: const SideBar(),
      ),
    );
  }
}

class PersonCard extends StatelessWidget {
  final String name;
  final String email;

  const PersonCard({
    super.key,
    required this.name,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2.0,
      child: ListTile(
        leading: const Icon(
          Icons.person,
          color: AppColor.mainColor,
        ),
        title: Text(name),
        subtitle: Text(
          email,
        ),
      ),
    );
  }
}
