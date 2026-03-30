import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'db_focus_flip_clock_entity.dart';
class AppDatabase extends GetxService {
  static AppDatabase get to => Get.find();
  late Database _db;
  @override
  Future<void> onInit() async {
    super.onInit();
    await _initDb();
  }
  Future<void> _initDb() async {
    final dbPath = await getDatabasesPath();
    _db = await openDatabase(
      join(dbPath, 'focus_flip_clock.db'),
      version: 1,
      onCreate: _onCreate,
    );
  }
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE focus_labels (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        color TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE focus_records (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        start_time TEXT NOT NULL,
        end_time TEXT NOT NULL,
        duration INTEGER NOT NULL,
        mode TEXT NOT NULL,
        label_id INTEGER,
        created_at TEXT NOT NULL,
        FOREIGN KEY (label_id) REFERENCES focus_labels (id) ON DELETE SET NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE exam_segments (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        duration_minutes INTEGER NOT NULL,
        sort_order INTEGER NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');
  }
  Future<List<FocusLabel>> getLabels() async {
    try {
      final rows = await _db.query(
        'focus_labels',
        orderBy: 'created_at ASC, id ASC',
      );
      return rows.map(FocusLabel.fromMap).toList();
    } catch (_) {
      return [];
    }
  }
  Future<int> insertLabel(FocusLabel label) async {
    try {
      return await _db.insert('focus_labels', label.toMap());
    } catch (_) {
      return -1;
    }
  }
  Future<void> updateLabel(FocusLabel label) async {
    try {
      await _db.update(
        'focus_labels',
        label.toMap(),
        where: 'id = ?',
        whereArgs: [label.id],
      );
    } catch (_) {}
  }
  Future<void> deleteLabel(int id) async {
    try {
      await _db.delete('focus_labels', where: 'id = ?', whereArgs: [id]);
    } catch (_) {}
  }
  Future<List<FocusRecord>> getRecordsByDateRange(
    String startDate,
    String endDate,
  ) async {
    try {
      final rows = await _db.query(
        'focus_records',
        where: 'created_at >= ? AND created_at <= ?',
        whereArgs: ['$startDate 00:00:00', '$endDate 23:59:59'],
        orderBy: 'created_at DESC, id DESC',
      );
      return rows.map(FocusRecord.fromMap).toList();
    } catch (_) {
      return [];
    }
  }
  Future<int> insertRecord(FocusRecord record) async {
    try {
      return await _db.insert('focus_records', record.toMap());
    } catch (_) {
      return -1;
    }
  }
  Future<void> deleteRecord(int id) async {
    try {
      await _db.delete('focus_records', where: 'id = ?', whereArgs: [id]);
    } catch (_) {}
  }
  Future<List<ExamSegment>> getExamSegments() async {
    try {
      final rows = await _db.query(
        'exam_segments',
        orderBy: 'sort_order ASC, id ASC',
      );
      return rows.map(ExamSegment.fromMap).toList();
    } catch (_) {
      return [];
    }
  }
  Future<int> insertExamSegment(ExamSegment segment) async {
    try {
      return await _db.insert('exam_segments', segment.toMap());
    } catch (_) {
      return -1;
    }
  }
  Future<void> updateExamSegment(ExamSegment segment) async {
    try {
      await _db.update(
        'exam_segments',
        segment.toMap(),
        where: 'id = ?',
        whereArgs: [segment.id],
      );
    } catch (_) {}
  }
  Future<void> deleteExamSegment(int id) async {
    try {
      await _db.delete('exam_segments', where: 'id = ?', whereArgs: [id]);
    } catch (_) {}
  }
}
