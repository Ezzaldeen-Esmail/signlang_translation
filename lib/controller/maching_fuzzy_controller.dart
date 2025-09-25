import 'core_controller.dart';

class MatchingWithFuzzyController {
  static final MatchingWithFuzzyController instance =
      MatchingWithFuzzyController._internal();

  factory MatchingWithFuzzyController() => instance;

  MatchingWithFuzzyController._internal();



    // Modified method to search for a specific term
  Future<List<Map<String, dynamic>>> searchWord(String term) async {
    final db = await DatabaseHelper.instance.database;
    
    // Search for the term in the database
    final List<Map<String, dynamic>> maps = await db.query(
      'words',
      where: 'wordInAr LIKE ?',
      whereArgs: ['%$term%'],
    );
    
    return maps;
  }

  Future<List<Map>> getAllWords() async {
    final db = await DatabaseHelper.instance.database;
    final List<Map> maps = await db.query('words');
    return maps;
  }
}
