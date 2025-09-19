import 'package:flutter/material.dart';
import 'package:signlang_translation/controller/maching_fuzzy_controller.dart';
import 'package:signlang_translation/core/constant/color.dart';
import 'package:signlang_translation/view/widget/sidebar.dart';

class ClassesScreen extends StatefulWidget {
  const ClassesScreen({super.key});

  @override
  State<ClassesScreen> createState() => _ClassesScreenState();
}

class _ClassesScreenState extends State<ClassesScreen> {
  List<int> id = [];
  List<String> names = [];

  getClasses() async {
    var result = await MatchingWithFuzzyController.instance.getAllWords();
    for (var word in result) {
      id.add(word['id']);
      names.add(word['wordInAr']);
    }
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getClasses();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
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
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 70.0),
          child: ListView.builder(
            itemCount: id.length,
            itemBuilder: (context, index) {
              return Card(
                margin: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5.0),
                      child: Text(
                        names[index],
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10.0),
                      child: Image.asset("assets/images/${id[index]}.png"),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        drawer: const SideBar(),
      ),
    );
  }
}
