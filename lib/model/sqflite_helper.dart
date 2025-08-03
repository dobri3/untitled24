import 'dart:html';

import 'package:path/path.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

class SqfliteHelper {
  static final SqfliteHelper _instance = SqfliteHelper._internal();

  factory SqfliteHelper() => _instance;

  SqfliteHelper._internal();

  static Database? _database;

  Future<Database?> get database async {
    if (_database != null){
      return _database;
    }
    _database = await initDatabase();
    return _database;
  }

  Future<Database> initDatabase() async {
    String databasePath = await getDatabasesPath();
    String dbPath = join(databasePath, 'my_database.db');
    return await openDatabase(dbPath, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
    CREATE TABLE users(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL,
    password TEXT NOT NULL)''');
  }

  Future<void> registerUser(String username, String password) async {
    final db = await database;
    await db!.insert('users', {'username': username, 'password': password});

    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', username);
  }

  Future<bool> loginUser (String username, String password) async {
    final db = await database;
    List<Map<String, dynamic>> result = await db!.query(
      'users',
      where: 'username = ? AND password = ?',
      whereArgs: [username, password]
    );

    if (result.isNotEmpty) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('username', username);
      return true;
    }

    return false;
  }

  Future<void> updateUsername(String newUsername) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? currentUsername = prefs.getString('username');

    if (currentUsername != null){
      final db = await database;
      await db!.update('users', {'username': newUsername},
      where: 'username = ?',
      whereArgs: [currentUsername]);

      await prefs.setString('username', newUsername);
    }
  }

  Future<String?> getLoggedInUsername() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('username');
  }

  Future<bool> checkUserExists(String username) async {
    final db = await database;
    List<Map<String, dynamic>> result = await db!.query('users',whereArgs: [username],
        where: 'username = ?');
    return result.isNotEmpty;
  }

  Future<void> updatePassword(String username, String newPassword) async {
    final db = await database;
    await db!.update('users', {'password': newPassword},
    where: 'username = ?',
    whereArgs: [username]);
  }
}