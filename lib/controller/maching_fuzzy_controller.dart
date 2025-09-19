import 'core_controller.dart';

class MatchingWithFuzzyController {
  static final MatchingWithFuzzyController instance =
      MatchingWithFuzzyController._internal();

  factory MatchingWithFuzzyController() => instance;

  MatchingWithFuzzyController._internal();



  getWord() async {
    final db = await DatabaseHelper.instance.database;

    final List maps = await db.rawQuery('SELECT  "wordInAr" FROM words');
    // return maps.map((map) => map['synonym'] as String).toList();

    return maps;
  }

  Future<List<Map>> getAllWords() async {
    final db = await DatabaseHelper.instance.database;
    final List<Map> maps = await db.query('words');
    return maps;
  }
}
