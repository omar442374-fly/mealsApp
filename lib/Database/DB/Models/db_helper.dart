import 'dart:async';
import 'dart:developer';

import 'package:meals_app/Database/DB/Models/meal_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  static final DbHelper helper = DbHelper();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), "meals.db");
    log(await getDatabasesPath());
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  FutureOr<void> _onCreate(Database db, int version) async {
    await db.execute('''
  CREATE TABLE meals(
   id INTEGER PRIMARY KEY AUTOINCREMENT,
   mealName TEXT,
   imageUrl TEXT,
   rate TEXT,
   time TEXT,
   descreption Text
   )
''');
  }

  Future insertmeal(Meal meal) async {
    final db = await database;
    Map<String, dynamic> mealmap = meal.toMap();
    return await db.insert("meals", mealmap);
  }

  Future<List<Meal>> getmeal() async {
    final db = await database;
    List<Map<String, dynamic>> mealjason = await db.query("meals");
    List<Meal> meals = mealjason
        .map((toElement) => Meal.fromMap(toElement))
        .toList();
    return meals;
  }

  Future updatemeal(Meal updatedmeal) async {
    final db = await database;
    return db.update(
      "meals",
      updatedmeal.toMap(),
      where: "mealName= ?",
      whereArgs: [updatedmeal.mealName],
    );
  }

  Future deletTask(String name) async {
    final db = await database;
    return db.delete("meals", where: "mealName= ?", whereArgs: [name]);
  }
}
