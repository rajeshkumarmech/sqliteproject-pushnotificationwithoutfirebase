import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../model/postmodel.dart';

class Apihelper {
  static final Apihelper instance = Apihelper._init();
  static Database? _database;

  Apihelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('posts.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE posts(
        id INTEGER PRIMARY KEY,
        title TEXT,
        body TEXT
      )
    ''');
  }

  Future<void> insertPosts(List<Post> posts) async {
    final db = await instance.database;

    await db.transaction((txn) async {
      await txn.delete('posts'); // Clear old data
      final batch = txn.batch();
      for (var post in posts) {
        batch.insert('posts', post.toJson());
      }
      await batch.commit(noResult: true);
    });
  }

  Future<List<Post>> getPosts() async {
    final db = await instance.database;
    final maps = await db.query('posts');
    return maps.map((e) => Post.fromJson(e)).toList();
  }
}
