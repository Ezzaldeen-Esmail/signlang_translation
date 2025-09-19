import 'package:flutter/material.dart';

import 'package:signlang_translation/core/constant/color.dart';
import 'package:signlang_translation/view/widget/alert_message.dart';
import 'package:signlang_translation/controller/maching_fuzzy_controller.dart';

class MatchScoreScreen extends StatefulWidget {
  const MatchScoreScreen({super.key});

  @override
  State<MatchScoreScreen> createState() => _MatchScoreScreenState();
}

class _MatchScoreScreenState extends State<MatchScoreScreen> {
  List<String>? words = [];
  
  String? imagepath;
  bool isLoading = false;
  final TextEditingController _controller = TextEditingController();

  // getSynonm() async {
  //   if (synonms.isEmpty) {
  //     synonms = await MatchingWithFuzzyController.instance.getSynonyms();
  //   }
  // }

  // getmatch(String term) async {
  //   var dis;
  //   if (matchingDistance.isNotEmpty) {
  //     matchingDistance.clear();
  //   }

  //   for (int i = 0; i < synonms.length; i++) {
  //     dis = await synonms[i]['synonym'].toString().levenshteinDistance(term);
  //     matchingDistance.add(dis);
  //   }
  // }

  // int findIndexOfSmallest(List<int> numbers) {
  //   if (numbers.isEmpty) {
  //     throw Exception('The list is empty.');
  //   }

  //   int smallest = numbers[0];
  //   int smallestIndex = 0;

  //   for (int i = 1; i < numbers.length; i++) {
  //     if (numbers[i] < smallest) {
  //       smallest = numbers[i];
  //       smallestIndex = i;
  //     }
  //   }

  //   return smallestIndex;
  // }

  @override
  void initState() {
    super.initState();
  }

  GlobalKey<FormState> formstate = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
    
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColor.mainColor, AppColor.primaryColor],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Form(
                  key: formstate,
                  child: TextFormField(
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "حقل فارغ";
                      }
                      return null;
                    },
                    textAlign: TextAlign.center,
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'أدخل الكلمة للبحث',
                      hintStyle: TextStyle(color: Colors.grey[600]),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide:
                            BorderSide(color: AppColor.mainColor, width: 2),
                      ),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.clear, color: Colors.grey),
                        onPressed: () {
                          _controller.clear();
                        },
                      ),
                      prefixIcon: IconButton(
                        icon:
                            const Icon(Icons.search, color: AppColor.mainColor),
                        onPressed: () async {
                          if (formstate.currentState!.validate()) {
                            setState(() {
                              isLoading = true;
                            });
                            // await getSynonm();
                            // await getmatch(_controller.text);

                            // synonIndex = findIndexOfSmallest(matchingDistance);

                            if ( 0 >= _controller.text.length) {
                              shoMessage(context);
                              setState(() {
                                isLoading = false;
                              });
                              return;
                            } else {
                              var result = await MatchingWithFuzzyController
                                  .instance
                                  .getWord();
                              setState(() {
                                if (result.isNotEmpty) {
                                  words!.clear();
                                  imagepath = null;
                                  imagepath =
                                      "assets/images/${result[0]['wordId']}.png";
                                  for (var row in result) {
                                    words!.add(row['synonym']);
                                  }
                                } else {
                                  shoMessage(context);
                                  imagepath = null;
                                  words!.clear();
                                }
                                isLoading = false;
                              });
                            }
                          }
                        },
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: isLoading
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          )
                        : imagepath == null
                            ? Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.image_search,
                                      size: 100,
                                      color: Colors.white,
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      'لا توجد صورة متاحة',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : Column(
                                children: [
                                  Card(
                                    elevation: 5,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: Image.asset(
                                        imagepath!,
                                        height: 224,
                                        width: 224,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                ],
                              ),
                  ),
                ),
              ],
            ),
          ),
        ),
        // drawer: const SideBar(),
      ),
    );
  }

  Future<dynamic> shoMessage(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) => const MessageAlert(
        title: "اشعار",
        content: "هذه الكلمة غير موجودة ... ",
        icon: Icon(
          Icons.not_interested,
          size: 70,
          color: AppColor.mainColor,
        ),
      ),
    );
  }
}
