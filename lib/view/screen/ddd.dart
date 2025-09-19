// import 'package:dart_levenshtein/dart_levenshtein.dart';
// import 'package:flutter/material.dart';

// import 'package:sign_trans/core/constant/color.dart';
// import 'package:sign_trans/view/widget/alert_message.dart';
// import 'package:sign_trans/view/widget/sidebar.dart';
// import 'package:sign_trans/view/widget/text_widget.dart';
// import 'package:sign_trans/controller/maching_fuzzy_controller.dart';

// class MatchScoreScreen extends StatefulWidget {
//   const MatchScoreScreen({super.key});

//   @override
//   State<MatchScoreScreen> createState() => _MatchScoreScreenState();
// }

// class _MatchScoreScreenState extends State<MatchScoreScreen> {
//   //  list to store the matching words to be displayed in the form
//   List<String>? words = [];
//   List synonms = [];
//   List<int> matchingDistance = [];
//   int x = 0;
//   List<Map<dynamic, dynamic>>? result;
//   int? synonIndex;
//   //
//   String? imagepath;
//   // controller for the text filed for search for matching words
//   final TextEditingController _controller = TextEditingController();

//   getSynonm() async {
//     if (synonms.isEmpty) {
//       synonms = await MatchingWithFuzzyController.instance.getSynonyms();
//     } else {}
//   }

//   getmatch(String term) async {
//     var dis;
//     if (matchingDistance.isNotEmpty) {
//       matchingDistance.clear();
//     }

//     for (int i = 0; i < synonms.length; i++) {
//       dis = await synonms[i]['synonym'].toString().levenshteinDistance(term);
//       matchingDistance.add(dis);
//     }
//   }

//   int findIndexOfSmallest(List<int> numbers) {
//     if (numbers.isEmpty) {
//       throw Exception('The list is empty.');
//     }

//     int smallest = numbers[0];
//     int smallestIndex = 0;

//     for (int i = 1; i < numbers.length; i++) {
//       if (numbers[i] < smallest) {
//         smallest = numbers[i];
//         smallestIndex = i;
//       }
//     }

//     return smallestIndex;
//   }

//   @override
//   void initState() {
//     // method is called when the widget is first created
//     super.initState();
//   }

//   // globle key to make validation on the textformfiled
//   GlobalKey<FormState> formstate = GlobalKey();
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: TextDirection.rtl,
//       child: Scaffold(
//         body: Container(
//           margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//           child: ListView(
//             children: [
//               Form(
//                 key: formstate,
//                 child: TextFormField(
//                   validator: (value) {
//                     if (value!.isEmpty) {
//                       return "حقل فارغ";
//                     }
//                     return null;
//                   },
//                   textAlign: TextAlign.center,
//                   controller: _controller,
//                   decoration: InputDecoration(
//                     icon: IconButton(
//                       icon: const Icon(Icons.search),
//                       onPressed: () async {
//                         // take the search text and search in the database for it
//                         if (formstate.currentState!.validate()) {
//                           await getSynonm();
//                           // await getSynonm();
//                           await getmatch(_controller.text);

//                           // get the index of the first matching string
//                           synonIndex = findIndexOfSmallest(matchingDistance);
// // check if the distance greate than entered text then say no
//                           if (matchingDistance[synonIndex!] >=
//                               _controller.text.length) {
//                             shoMessage(context);
//                             return;
//                           } else {
//                             // result = await _matchingWithFuzzy.matchingWord(_controller.text);
//                             result = await MatchingWithFuzzyController.instance
//                                 .getSynonymsForWord(
//                                     synonms[synonIndex!]['synonym']);
//                             // print(result![0]['wordId']);
//                             // to get the number of class of image and join it with the path and extension
//                             setState(() {
//                               if (result!.isNotEmpty) {
//                                 words!.clear();
//                                 imagepath = null;
//                                 imagepath =
//                                     "assets/images/${result![0]['wordId']}.png";
//                                 for (var row in result!) {
//                                   words!.add(row['synonym']);
//                                 }
//                               } else {
//                                 shoMessage(context);
//                                 imagepath = null;
//                                 words!.clear();
//                               }
//                             });
//                           }
//                         }
//                       },
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(
//                 height: 20,
//               ),
//               Center(
//                 child: Card(
//                   child: imagepath == null
//                       ? const SizedBox(
//                           height: 224,
//                           width: 224,
//                         )
//                       : Image.asset(
//                           imagepath!,
//                           height: 224,
//                           width: 224,
//                         ),
//                 ),
//               ),
//               // Container(
//               //   margin: const EdgeInsets.symmetric(vertical: 5),
//               //   child: const TextWidget(
//               //     data: "المرادفات",
//               //     fontSize: 18,
//               //     fontWeight: FontWeight.bold,
//               //   ),
//               // ),
//               // SizedBox(
//               //   height: 350,
//               //   child: Padding(
//               //     padding: const EdgeInsets.all(40.0),
//               //     child: ListView.builder(
//               //         shrinkWrap: true,
//               //         itemCount: words!.length,
//               //         itemBuilder: (context, index) {
//               //           return Center(
//               //             child: Padding(
//               //               padding: const EdgeInsets.all(8.0),
//               //               child: Card(
//               //                 child: Container(
//               //                     padding: const EdgeInsets.symmetric(
//               //                         horizontal: 50, vertical: 15),
//               //                     child: Text(
//               //                       words![index],
//               //                       style: const TextStyle(
//               //                           fontWeight: FontWeight.bold),
//               //                     )),
//               //               ),
//               //             ),
//               //           );
//               //         }),
//               //   ),
//               // ),
//             ],
//           ),
//         ),
//         drawer: const SideBar(),
//       ),
//     );
//   }

//   Future<dynamic> shoMessage(BuildContext context) {
//     return showDialog(
//       context: context,
//       builder: (context) => const MessageAlert(
//         title: "اشعار",
//         content: "هذه الكلمة غير موجودة ... ",
//         icon: Icon(
//           Icons.not_interested,
//           size: 70,
//           color: AppColor.mainColor,
//         ),
//       ),
//     );
//   }
// }