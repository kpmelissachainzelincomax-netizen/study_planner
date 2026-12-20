
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  DatabaseHelper._();

  static final DatabaseHelper instance = DatabaseHelper._();

  Database? _database;

  // Initialize the database and create the goals table.
  Future<Database> initDatabase() async {
    if (_database != null) {
      return _database!;
    }

    _database = await openDatabase(
      'goals.db',
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE goals (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            subject TEXT NOT NULL,
            hours INTEGER NOT NULL,
            done INTEGER NOT NULL
          )
        ''');

        // Add the original study goals when the database is first created.
        await db.insert('goals', {
          'subject': 'Chemistry',
          'hours': 3,
          'done': 0,
        });

        await db.insert('goals', {
          'subject': 'Ikinyarwanda',
          'hours': 2,
          'done': 0,
        });

        await db.insert('goals', {
          'subject': 'DBMS',
          'hours': 4,
          'done': 0,
        });
      },
    );

    return _database!;
  }

  //  Get the database.
  Future<Database> get database async {
    return _database ?? await initDatabase();
  }

  //  Insert a new study goal.
  Future<int> insertGoal(Map<String, dynamic> goal) async {
    final db = await database;

    return db.insert('goals', {
      'subject': goal['subject'],
      'hours': goal['hours'],
      'done': goal['done'] == true ? 1 : 0,
    });
  }

  //  Retrieve all saved study goals.
  Future<List<Map<String, dynamic>>> getGoals() async {
    final db = await database;

    final rows = await db.query(
      'goals',
      orderBy: 'id ASC',
    );

    return rows.map((row) {
      return {
        'id': row['id'],
        'subject': row['subject'],
        'hours': row['hours'],
        'done': row['done'] == 1,
      };
    }).toList();
  }

  //  Update the completion status of a goal.
  Future<int> updateGoal(int id, bool done) async {
    final db = await database;

    return db.update(
      'goals',
      {'done': done ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  //  Delete a goal.
  Future<int> deleteGoal(int id) async {
    final db = await database;

    return db.delete(
      'goals',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}