import 'package:flutter/material.dart';
import 'package:signlang_translation/core/constant/color.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> splashData = [
    {
      "title":
          "ابدأ في استخدام تطبيق الترجمة الاشارة اليمنية اليوم واختبر قوة التواصل!",
      "image": "assets/images/onboarding/onboarding1.png"
    },
    {
      "title":
          "قم بكسر حواجز الاتصال وتمكين الأفراد الصم من خلال تطبيق ترجمة الاشارة اليمنية",
      "image": "assets/images/onboarding/onboarding2.png"
    },
    {
      "title": "نحن ملتزمون بتقديم ترجمات دقيقة وموثوقة لتمكين الأفراد الصم.",
      "image": "assets/images/onboarding/onboarding3.png"
    },
    {
      "title":
          "ردود الفعل الخاص بك هو قيمة بالنسبة لنا. الرجاء مساعدتنا في تحسين التطبيق من خلال مشاركة أفكارك واقتراحاتك.",
      "image": "assets/images/onboarding/onboarding4.png"
    },
  ];

  AnimatedContainer _buildDots({required int index}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(50),
        ),
        color: AppColor.primaryColor,
      ),
      margin: const EdgeInsets.only(right: 5),
      height: 10,
      curve: Curves.easeIn,
      width: _currentPage == index ? 20 : 10,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: AppColor.primaryColor,
          child: Column(
            children: <Widget>[
              Expanded(
                flex: 3,
                child: PageView.builder(
                  controller: _controller,
                  itemCount: splashData.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Column(
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.only(top: 20.0),
                          child: Image.asset(
                            'assets/images/logo.png',
                            width: 80,
                            height: 80,
                          ),
                        ),
                        const Spacer(flex: 2),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 15.0),
                          child: Text(
                            splashData[index]['title']!.toUpperCase(),
                            textDirection: TextDirection.rtl,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF424242),
                            ),
                          ),
                        ),
                        const Spacer(
                          flex: 2,
                        ),
                        AspectRatio(
                          aspectRatio: 16 / 9,
                          child: Image.asset(
                            splashData[index]['image']!,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const Spacer(),
                      ],
                    );
                  },
                  onPageChanged: (value) =>
                      setState(() => _currentPage = value),
                ),
              ),
              Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.only(top: 40.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          splashData.length,
                          (int index) => _buildDots(index: index),
                        ),
                      ),
                    ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40.0),
                      child: SizedBox(
                        height: 45,
                        width: MediaQuery.of(context).size.width,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              shape: const StadiumBorder(),
                              backgroundColor: AppColor.mainColor),
                          onPressed: () {
                            if (_currentPage + 1 == splashData.length){
                              Navigator.of(context).pushReplacementNamed('create_account');
                            }
                            _controller.nextPage(
                              duration: const Duration(milliseconds: 200),
                              curve: Curves.easeIn,
                            );
                          },
                          child: Text(
                            _currentPage + 1 == splashData.length
                                ? 'التـسـجـــيل'
                                : 'التـــالـي',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
