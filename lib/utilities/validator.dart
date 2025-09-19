class Validator {
  Validator._();
  static final Validator __instance=Validator._();
  static Validator get validator => __instance;

  String? usernameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'الرجاء ادخال اسم المستخدم !!!';
    }
    return null;
  }

  String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'الرجاء ادخال الايميل !!!';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
        .hasMatch(value)) {
      return 'الرجاء ادخال ايميل صحيح !!!';
    }
    return null;
  }
  String? passwordValidator(String? value) {
    if (value!.isEmpty) {
      return 'الرجاء ادخال كلمة المرور !!!';
    }
    if (value.length < 4) {
      return 'يجب أن تتكون كلمة المرور من 4 أحرف على الأقل';
    }
    return null;
  }


}
