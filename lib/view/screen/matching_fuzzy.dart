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
  List<Map<String, dynamic>>? searchResults = [];
  String? imagepath;
  bool isLoading = false;
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  GlobalKey<FormState> formstate = GlobalKey();

  // New method to handle the search
  Future<void> searchForTerm(String term) async {
    if (term.isEmpty) return;

    setState(() {
      isLoading = true;
      imagepath = null;
      searchResults = [];
    });

    try {
      final results = await MatchingWithFuzzyController.instance.searchWord(term);
      
      setState(() {
        searchResults = results;
        
        if (results.isNotEmpty) {
          // Use the first matching result to get the image
          final wordId = results[0]['id'];
          imagepath = "assets/images/$wordId.png";
        } else {
          imagepath = null;
          shoMessage(context);
        }
        
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
        imagepath = null;
        searchResults = [];
      });
      // Handle error appropriately
      print('Search error: $e');
    }
  }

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
                          setState(() {
                            imagepath = null;
                            searchResults = [];
                          });
                        },
                      ),
                      prefixIcon: IconButton(
                        icon: const Icon(Icons.search, color: AppColor.mainColor),
                        onPressed: () async {
                          if (formstate.currentState!.validate()) {
                            await searchForTerm(_controller.text);
                          }
                        },
                      ),
                    ),
                    onFieldSubmitted: (value) async {
                      if (formstate.currentState!.validate()) {
                        await searchForTerm(value);
                      }
                    },
                  ),
                ),
                const SizedBox(height: 20),
                
                // Display search results count
                if (searchResults != null && searchResults!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(
                      'تم العثور على ${searchResults!.length} نتيجة',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                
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
                                      searchResults == null 
                                          ? 'ابحث عن كلمة'
                                          : 'لا توجد صورة متاحة',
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
                                        errorBuilder: (context, error, stackTrace) {
                                          return Container(
                                            height: 224,
                                            width: 224,
                                            color: Colors.grey[300],
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Icon(Icons.image_not_supported, size: 50),
                                                Text('الصورة غير موجودة'),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  
                                  // Display the Arabic word
                                  if (searchResults!.isNotEmpty)
                                    Text(
                                      'الكلمة: ${searchResults![0]['wordInAr']}',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                ],
                              ),
                  ),
                ),
              ],
            ),
          ),
        ),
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