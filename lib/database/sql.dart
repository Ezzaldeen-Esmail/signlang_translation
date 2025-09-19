// import 'package:path/path.dart';
// import 'package:sqflite/sqflite.dart';
//
// class SqlDb {
//   static Database? _db;
//
//   Future<Database?> get db async {
//     if (_db == null) {
//       _db = await initialDb();
//       return _db;
//     } else {
//       return _db;
//     }
//   }
//
//   initialDb() async {
//     String databasepath = await getDatabasesPath();
//     String path = join(databasepath, 'sign.db');
//
//     Database mydb = await openDatabase(path,
//         onCreate: _onCreate, onUpgrade: _onUpgrade, version: 5);
//     return mydb;
//   }
//
//   _onUpgrade(Database db, int oldversion, int newversion) async {
//     print('onUpgrade');
//     await db.execute('''
//         CREATE TABLE savedLogin (
//           ligned INTEGER
//         )
//       ''');
//   }
//
//   // _onCreate
//   _onCreate(Database db, int version) async {
//     print('Oncreate');
//     // Create the MainClass table
//     await db.execute('''
//         CREATE TABLE MainClass (
//           id INTEGER PRIMARY KEY,
//           word TEXT NOT NULL
//         )
//       ''');
//
//     // Create the PrimaryClass table
//     await db.execute('''
//         CREATE TABLE PrimaryClass (
//           mainClassId INTEGER,
//           word TEXT NOT NULL,
//           FOREIGN KEY (mainClassId) REFERENCES MainClass(id)
//         )
//       ''');
//
//     // Create the User table
//     await db.execute('''
//         CREATE TABLE User (
//           id INTEGER PRIMARY KEY AUTOINCREMENT,
//           name TEXT NOT NULL,
//           email TEXT NOT NULL,
//           password TEXT NOT NULL
//         )
//       ''');
//
//     //
//     //
//     await insertedData(db);
//     await primaryInsertedData(db);
//   }
//
//   insertedData(Database db) async {
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [0, 'حيوانات']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [1, 'منتبه']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [2, 'دكتور']);
//     await db
//         .rawInsert('INSERT INTO MainClass (id, word) VALUES (?, ?)', [3, 'أخ']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [4, 'بناء']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [5, 'رخيص']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [6, 'ممتاز']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [7, 'صديق']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [8, 'جيد']);
//     await db
//         .rawInsert('INSERT INTO MainClass (id, word) VALUES (?, ?)', [9, 'هو']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [10, 'كيف']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [11, 'زوج']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [12, 'ميكانيكي']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [13, 'صباح']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [14, 'طائرة']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [15, 'رئيس']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [16, 'رضى']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [17, 'مدرسة']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [18, 'سبعة']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [19, 'سته']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [20, 'معلم']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [21, 'مترجم']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [22, 'خضروات']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [23, 'جيد جدا']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [24, 'انتظار']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [25, 'يغسل']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [26, 'صانع ساعات']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [27, 'ماذا']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [28, 'متى']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [29, 'من']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [30, 'ان شاء الله']);
//     await db.rawInsert(
//         'INSERT INTO MainClass (id, word) VALUES (?, ?)', [31, 'حقك']);
//   }
//
//   primaryInsertedData(Database db) async {
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [0, 'حيوانات']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [0, 'كائنات حية']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [0, 'الحيوانات']);
//     //
//     //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [1, 'منتبه']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [1, 'مركز']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [1, 'مصحصح']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [1, 'متيقض']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [1, 'حذر']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [1, 'متحذر']);
//     //
//     //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [2, 'دكتور']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [2, 'طبيب']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [2, 'الدكتور']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [2, 'الطبيب']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [2, 'الدكتورة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [2, 'الدكتوره']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [2, 'دكتورة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [2, 'دكتوره']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [2, 'طبيبة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [2, 'طبيبه']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [2, 'الطبيبة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [2, 'الطبيبه']);
//
// //
// //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [3, 'أخ']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [3, 'الأخ']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [3, 'الشقيق']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [3, 'شقيق']);
//
// //
// //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [4, 'بناء']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [4, 'البناء']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [4, 'مقاول']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [4, 'المقاول']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [4, 'أسطة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [4, 'الأ سطة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [4, 'معلم بناء']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [4, 'معلم البناء']);
//     //
//     //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [5, 'رخيص']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [5, 'منخفض القيمة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [5, 'سعر زهيد']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [5, 'سعر رخيص']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [5, 'سعر قليل']);
//     //
//     //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [6, 'ممتاز']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [6, 'رائع']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [6, 'الممتاز']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [6, 'متميز']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [6, 'المتميز']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [6, 'حسن']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [6, 'مذهل']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [6, 'رهيب']);
//     //
//     //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [7, 'صديق']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [7, 'رفيق']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [7, 'الصديق']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [7, 'الرفيق']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [7, 'الصاحب']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [7, 'زميل']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [7, 'الزميل']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [7, 'صاحبي']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [7, 'صاحب']);
//
// //
// //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [8, 'جيد']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [8, 'الجيد']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [8, 'مستوى جيد']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [8, 'لاباس']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [8, 'لابأس']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [8, 'متوسط']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [9, 'هو']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [9, 'ذاك']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [9, 'ذالك الشخص']);
//
// //
// //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [10, 'كيف']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [10, 'كيفه']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [10, 'كيفة']);
//
// //
// //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [11, 'زوج']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [11, 'شريك حياة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [11, 'شريك الحياة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [11, 'شريك الحياه']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [11, 'شريك حياه']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [11, 'رب الاسره']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [11, 'رب الاسرة']);
//
// //
// //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [12, 'ميكانيكي']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [12, 'مهندس سيارات']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [12, 'مهندس السيارات']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [12, 'المصلح']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [12, 'مصلح سيارات']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [12, 'بنشري']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [12, 'مصلح السيارات']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [12, 'البنشري']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [12, 'مبنشر السيارات']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [12, 'مبنشر سيارات']);
//
// //
// //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [13, 'صباح']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [13, 'الصبح']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [13, 'الصباح']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [13, 'وقت الصبح']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [13, 'وقت الصباح']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [13, 'صبيحه']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [13, 'الصبيحة']);
//
//     //
//     //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [14, 'طائرة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [14, 'طيارة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [14, 'طائره']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [14, 'طياره']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [14, 'الطيارة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [14, 'الطياره']);
//     //
//     //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [15, 'رئيس']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [15, 'الرئيس']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [15, 'الرئيسه']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [15, 'الرئيسة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [15, 'حاكم']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [15, 'الحاكم']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [15, 'الزعيم']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [15, 'زعيم']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [15, 'القائد']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [15, 'قائد']);
//
// //
// //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [16, 'رضى']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [16, 'وافق']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [16, 'رضي']);
// //
// //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [17, 'مدرسة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [17, 'مدرسه']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [17, 'المدرسة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [17, 'المدرسه']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [17, 'معلامة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [17, 'المعلامة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [17, 'معلامه']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [17, 'المعلامه']);
//
//     //
//     //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [18, 'سبعة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [18, 'سبعه']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [18, 'العدد سبعه']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [18, 'العدد سبعة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [18, 'رقم سبعه']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [18, 'رقم سبعة']);
//     //
//     //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [19, 'سته']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [18, 'ستة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [18, 'العدد سته']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [18, 'العدد ستة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [18, 'رقم سته']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [18, 'رقم ستة']);
//     //
//     //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'معلم']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'المعلم']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'معلمة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'معلمه']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'المعلمه']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'المعلمة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'مدرس']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'المدرس']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'استاذ']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'أستاذ']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'الاستاذ']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'الأستاذ']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'ألاستاذ']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'أستاذه']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'الاستاذه']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'الأستاذة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'ألأستاذة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'استاذة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [20, 'استاذه']);
//
// //
// //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [21, 'مترجم']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [21, 'المترجم']);
//     //
//     //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [22, 'خضروات']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [22, 'الخضروات']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [22, 'الخضره']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [22, 'الخضرة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [22, 'خضره']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [22, 'خضرة']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [22, 'مخضرات']);
//     //
//     //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [23, 'جيد جدا']);
//
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [24, 'انتظر']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [24, 'إنتظر']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [24, 'راعي']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [24, 'سنب']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [24, 'ريع']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [24, 'شارح']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [24, 'استني']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [24, 'إستني']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [24, 'إستنى']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [24, 'استنى']);
//     //
//     //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [25, 'يغسل']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [25, 'ينظف']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [25, 'يصبن']);
//
//     //
//     //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [26, 'صانع ساعات']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [26, 'صانع الساعات']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [26, 'مصنع ساعات']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [26, 'مصنع الساعات']);
//
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [27, 'ماذا']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [27, 'ايش']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [27, 'إيش']);
//
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [28, 'متى']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [28, 'باي وقت']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [28, 'ايحين']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [28, 'متي']);
//     //
//     //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [29, 'من']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [29, 'منو']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [29, 'مني']);
//
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [30, 'ان شاء الله']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [30, 'أن شاء الله']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [30, 'أن شأ الله']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [30, 'إن شاء الله']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [30, 'إن شأ الله']);
//     //
//     //
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [31, 'حقك']);
//     await db.rawInsert(
//         'INSERT INTO PrimaryClass (mainClassId, word) VALUES (?, ?)',
//         [31, 'ملكك']);
//   }
//
//   Future<List<Map>> selecteData(String sql) async {
//     Database? mydb = await db;
//     List<Map> response = await mydb!.rawQuery(sql);
//     return response;
//   }
//
//   insertData(String sql) async {
//     Database? mydb = await db;
//     int response = await mydb!.rawInsert(sql);
//     return response;
//   }
//
//   deleteData(String sql) async {
//     Database? mydb = await db;
//     int response = await mydb!.rawDelete(sql);
//     return response;
//   }
//
// // updateData(String sql) async {
// //   Database? mydb = await db;
// //   int response = await mydb!.rawUpdate(sql);
// //   return response;
// // }
// }
