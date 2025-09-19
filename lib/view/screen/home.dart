import 'package:flutter/material.dart';
import 'package:signlang_translation/core/constant/color.dart';
import 'package:signlang_translation/view/widget/text_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
          margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
          child: ListView(
            children: [
              const TextWidget(
                data: "مرحبا بكم",
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              const SizedBox(
                height: 30,
              ),
              const Text(
                "هذا التطبيق مشروع تخرج طلاب في قسم تقنية المعلومات. يعمل هذا التطبيق على ترجمة 18  اشارة من لغة الاشارة السعودية الى النص والعكس...!",
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.normal,
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              Center(
                child: MaterialButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed('classes');
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                    decoration: BoxDecoration(
                        color: AppColor.primaryColor,
                        borderRadius: BorderRadius.circular(15)),
                    child: const Text(
                      'تصفح الإشارات المتوفرة',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
            ],
          ),
    );
  }
}
