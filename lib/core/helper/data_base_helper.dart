import 'package:mizan_app/features/installments/data/installment_model.dart';
import 'package:sqflite/sqflite.dart';

class DataBaseHelper {
  DataBaseHelper._();

  static final DataBaseHelper instance = DataBaseHelper._();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = '$dbPath/installments.db';
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE installments(
        id TEXT PRIMARY KEY,
        installment TEXT NOT NULL,
        date TEXT NOT NULL,
        notes TEXT NOT NULL
      )
      ''');
  }

  Future<int> creatInstallment(Installment installment) async {
    Database db = await database;
    return await db.insert("installments", installment.toMap());
  }

  Future<List<Installment>> getInstallments() async {
    Database db = await database;
    final List<Map<String, dynamic>> installmentAsMap = await db.query("installments");
    List<Installment> installment = installmentAsMap.map((user) => Installment.fromMap(user)).toList();
    return installment;
  }

  Future<int> updateInstallment(Installment installment) async {
    Database db = await database;
    return await db.update("installments", installment.toMap(), where: "id = ?", whereArgs: [installment.id]);
  }

  Future<int> deleteInstallment(String id) async {
    Database db = await database;
    return await db.delete("installments", where: "id = ?", whereArgs: [id]);
  }

  Future clearInstallment() async {
    Database db = await database;
    await db.delete('installments');
  }

  Future dropDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = '$dbPath/installments.db';
    await deleteDatabase(path);
  }
}
