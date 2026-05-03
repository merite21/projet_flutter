import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'app.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT NOT NULL,
            email TEXT NOT NULL UNIQUE,
            password TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE etudiants(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nom TEXT NOT NULL,
            email TEXT NOT NULL,
            telephone TEXT NOT NULL,
            avatar INTEGER NOT NULL DEFAULT 0
          )
        ''');
        // Pré-enregistrement des étudiants
        await db.insert('etudiants', {'nom': 'Lucas Bernard', 'email': 'lucas.b@example.com', 'telephone': '+229 01 95 98 76', 'avatar': 0});
        await db.insert('etudiants', {'nom': 'Emma Moreau', 'email': 'emma.m@example.com', 'telephone': '+229 01 40 11 22', 'avatar': 1});
        await db.insert('etudiants', {'nom': 'Julien Petit', 'email': 'julien.p@example.com', 'telephone': '+229 01 65 55 44', 'avatar': 2});
        await db.insert('etudiants', {'nom': 'Chloé Lefebvre', 'email': 'chloe.l@example.com', 'telephone': '+229 01 31 88 99', 'avatar': 3});
        await db.insert('etudiants', {'nom': 'Thomas Dubois', 'email': 'thomas.d@example.com', 'telephone': '+229 01 48 99 00', 'avatar': 4});
        await db.insert('etudiants', {'nom': 'Marie Kouassi', 'email': 'marie.k@example.com', 'telephone': '+229 01 22 33 44', 'avatar': 1});
        await db.insert('etudiants', {'nom': 'Ange Hounkpè', 'email': 'ange.h@example.com', 'telephone': '+229 01 77 88 55', 'avatar': 2});
      },
    );
  }

  // Insérer un utilisateur
  static Future<void> insertUser(String username, String email, String password) async {
    final db = await database;
    await db.insert(
      'users',
      {'username': username, 'email': email, 'password': password},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Vérifier les identifiants
  static Future<List<Map<String, dynamic>>> getUser(String email, String password) async {
    final db = await database;
    return db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
  }

  // Récupérer tous les étudiants
  static Future<List<Map<String, dynamic>>> getEtudiants() async {
    final db = await database;
    return db.query('etudiants');
  }

  // Ajouter un étudiant
  static Future<void> insertEtudiant(String nom, String email, String telephone) async {
    final db = await database;
    await db.insert('etudiants', {
      'nom': nom,
      'email': email,
      'telephone': telephone,
      'avatar': 0,
    });
  }
}