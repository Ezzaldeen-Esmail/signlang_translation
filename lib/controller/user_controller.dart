import 'package:shared_preferences/shared_preferences.dart';
import 'package:signlang_translation/model/user_model.dart';
import 'package:signlang_translation/controller/core_controller.dart';

class UserController {
  static final UserController instance = UserController._internal();

  factory UserController() => instance;

  UserController._internal();

  Future<int> createUserAccount(User user) async {
    final db = await DatabaseHelper.instance.database;
    return await db.insert('users', user.toMap());
  }

  Future<void> updateUser(User user) async {
    final db = await DatabaseHelper.instance.database;
    await db
        .update('users', user.toMap(), where: 'id = ?', whereArgs: [user.id]);
  }

  Future<void> deleteUser(int userId) async {
    final db = await DatabaseHelper.instance.database;
    await db.delete('users', where: 'id = ?', whereArgs: [userId]);
  }

  Future<List<User>> getAllUsers() async {
    final db = await DatabaseHelper.instance.database;
    final List<Map<String, dynamic>> maps = await db.query('users');
    return List.generate(maps.length, (i) => User.fromMap(maps[i]));
  }

  getUserById(int userId) async {
    final db = await DatabaseHelper.instance.database;
    final List<Map<String, dynamic>> maps =
        await db.query('users', where: 'id = ?', whereArgs: [userId]);
    if (maps.isNotEmpty) {
      return User.fromMap(maps.first);
    } else {
      return null;
    }
  }

  login(String username, String password) async {
    final db = await DatabaseHelper.instance.database;
    final List<Map<String, dynamic>> maps = await db.query('users',
        where: 'username = ? AND password =?', whereArgs: [username, password]);
    return maps;
  }

  Future<int> checkLoggedInUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.reload();
    int? userId = prefs.getInt('userid');
    bool? isLoggedIn = prefs.getBool('islogin');
    if (isLoggedIn != null && isLoggedIn == true && userId != null) {
      return userId;
    } else {
      return 0;
    }
  }

  Future<void> saveLoggedInUser(int userId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.reload();
    prefs.setInt('userid', userId);
    prefs.setBool('islogin', true);
  }

  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove('userid');
    prefs.remove('islogin');
    prefs.clear();
  }
}
