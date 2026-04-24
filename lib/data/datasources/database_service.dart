import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/earthquake_model.dart';

class DatabaseService {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'sessiz_deprem.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE earthquakes(
            id TEXT PRIMARY KEY,
            location TEXT,
            magnitude REAL,
            time TEXT,
            latitude REAL,
            longitude REAL,
            depth REAL
          )
        ''');
      },
    );
  }

  Future<void> insertEarthquake(EarthquakeModel earthquake) async {
    final db = await database;
    await db.insert(
      'earthquakes',
      earthquake.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<EarthquakeModel>> getSavedEarthquakes() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('earthquakes', orderBy: 'time DESC');
    return List.generate(maps.length, (i) => EarthquakeModel.fromJson(maps[i]));
  }
}
