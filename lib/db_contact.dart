import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  // --- SINGLETON (just one instance of the DB)
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _db;

  DatabaseHelper._init();

  // --- Open the database (or create it if it doesn't exist)
  Future<Database> get database async {
    if (_db != null) return _db!;

    String dbPath = await getDatabasesPath();            // Path to DB folder
    String path = join(dbPath, "bd_contact.db");        // Database name

    _db = await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );

    return _db!;
  }

  // --- Create table
  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE contacts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        number TEXT
      )
    ''');
  }
Future<int> updateContact(int id, String newNumber) async {
  final db = await database;
  return await db.update(
    "contacts",
    { "number": newNumber },
    where: "id = ?",
    whereArgs: [id],
  );
}

  // --- Insert contact
  Future<int> addContact(String name,  String number) async {
    final db = await database;

    return await db.insert("contacts", {
      "name": name,
      "number": number,
    });
  }
  // --- Delete contact
Future<int> deleteContact(int id) async {
  final db = await database;
  return await db.delete(
    "contacts",
    where: "id = ?",
    whereArgs: [id],
  );
}


  // --- Read all contacts
  Future<List<Map<String, dynamic>>> getContacts() async {
    final db = await database;
    return await db.query("contacts");
  }
}
