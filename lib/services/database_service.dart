import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/learning_material.dart';
import '../models/quiz_question.dart';
import 'sample_data.dart';

class DatabaseService {
  static const String _databaseName = 'learning_app.db';
  static const int _databaseVersion = 1;

  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    try {
      final String path = join(await getDatabasesPath(), _databaseName);
      final Database database = await openDatabase(
        path,
        version: _databaseVersion,
        onCreate: _onCreate,
        onConfigure: _onConfigure,
      );
      
      print('Database initialized successfully at: $path');
      return database;
    } catch (e) {
      print('Error initializing database: $e');
      rethrow;
    }
  }

  Future<void> _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future<void> _onCreate(Database db, int version) async {
    final Batch batch = db.batch();

    // Create materials table
    batch.execute('''
      CREATE TABLE materials(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        category TEXT NOT NULL,
        isBookmarked INTEGER DEFAULT 0,
        createdAt INTEGER NOT NULL
      )
    ''');

    // Create quiz questions table
    batch.execute('''
      CREATE TABLE quiz_questions(
        id INTEGER PRIMARY KEY,
        question TEXT NOT NULL,
        options TEXT NOT NULL,
        correctAnswerIndex INTEGER NOT NULL,
        explanation TEXT NOT NULL,
        category TEXT NOT NULL
      )
    ''');

    try {
      await batch.commit();
      print('Database tables created successfully');
      
      // Insert sample data
      await _insertSampleData(db);
    } catch (e) {
      print('Error creating database tables: $e');
      rethrow;
    }
  }

  Future<void> _insertSampleData(Database db) async {
    try {
      final Batch batch = db.batch();

      // Insert sample learning materials
      for (final material in SampleData.learningMaterials) {
        batch.insert(
          'materials',
          material.toMap(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }

      // Insert sample quiz questions
      for (final question in SampleData.quizQuestions) {
        batch.insert(
          'quiz_questions',
          question.toMap(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }

      await batch.commit();
      print('Sample data inserted successfully');
    } catch (e) {
      print('Error inserting sample data: $e');
    }
  }

  // CRUD Operations for Learning Materials
  Future<int> insertMaterial(LearningMaterial material) async {
    final Database db = await database;
    return await db.insert(
      'materials',
      material.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<LearningMaterial>> getAllMaterials() async {
    final Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'materials',
      orderBy: 'createdAt DESC',
    );
    return maps.map((map) => LearningMaterial.fromMap(map)).toList();
  }

  Future<List<LearningMaterial>> getMaterialsByCategory(String category) async {
    final Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'materials',
      where: 'category = ?',
      whereArgs: [category],
      orderBy: 'createdAt DESC',
    );
    return maps.map((map) => LearningMaterial.fromMap(map)).toList();
  }

  Future<int> updateMaterial(LearningMaterial material) async {
    final Database db = await database;
    return await db.update(
      'materials',
      material.toMap(),
      where: 'id = ?',
      whereArgs: [material.id],
    );
  }

  Future<int> deleteMaterial(int id) async {
    final Database db = await database;
    return await db.delete(
      'materials',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Bookmark operations
  Future<void> toggleBookmark(int materialId, bool isBookmarked) async {
    final Database db = await database;
    await db.update(
      'materials',
      {'isBookmarked': isBookmarked ? 1 : 0},
      where: 'id = ?',
      whereArgs: [materialId],
    );
  }

  Future<List<LearningMaterial>> getBookmarkedMaterials() async {
    final Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'materials',
      where: 'isBookmarked = 1',
      orderBy: 'createdAt DESC',
    );
    return maps.map((map) => LearningMaterial.fromMap(map)).toList();
  }

  // Quiz operations
  Future<List<QuizQuestion>> getQuizQuestionsByCategory(String category) async {
    final Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'quiz_questions',
      where: 'category = ?',
      whereArgs: [category],
    );
    return maps.map((map) => QuizQuestion.fromMap(map)).toList();
  }

  // Close database
  Future<void> close() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }
}