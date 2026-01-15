// lib/db/database_helper.dart

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/car_model.dart';
import '../models/order_model.dart';

class DatabaseHelper {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  static Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'rental_rohman.db');

    return await openDatabase(
      path,
      version: 3, // Naik ke versi 3 karena ada perubahan struktur tabel cars
      onCreate: (db, version) async {
        // Tabel Mobil dengan kolom lengkap
        await db.execute('''
          CREATE TABLE cars(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            brand TEXT NOT NULL,
            price INTEGER NOT NULL,
            imagePath TEXT,
            transmisi TEXT,
            bahanBakar TEXT,
            kursi INTEGER,
            hasAc INTEGER
          )
        ''');

        // Tabel Pesanan
        await db.execute('''
          CREATE TABLE orders(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            car TEXT NOT NULL,
            days INTEGER NOT NULL,
            total INTEGER NOT NULL,
            created_at TEXT NOT NULL
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        // Jika user melakukan update dari versi lama ke versi 3
        if (oldVersion < 3) {
          // Tambahkan kolom baru ke tabel cars yang sudah ada
          await db.execute("ALTER TABLE cars ADD COLUMN transmisi TEXT DEFAULT 'Manual'");
          await db.execute("ALTER TABLE cars ADD COLUMN bahanBakar TEXT DEFAULT 'Bensin'");
          await db.execute("ALTER TABLE cars ADD COLUMN kursi INTEGER DEFAULT 5");
          await db.execute("ALTER TABLE cars ADD COLUMN hasAc INTEGER DEFAULT 1");
        }
        
        // Logika upgrade versi sebelumnya (untuk tabel orders)
        if (oldVersion < 2) {
          await db.execute('''
            CREATE TABLE IF NOT EXISTS orders(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              name TEXT NOT NULL,
              car TEXT NOT NULL,
              days INTEGER NOT NULL,
              total INTEGER NOT NULL,
              created_at TEXT NOT NULL
            )
          ''');
        }
      },
    );
  }

  // --- CRUD CARS ---

  static Future<List<Car>> getCars() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = 
        await db.query('cars', orderBy: 'id DESC');
    return List.generate(maps.length, (i) => Car.fromMap(maps[i]));
  }

  static Future<int> insertCar(Car car) async {
    final db = await database;
    return await db.insert(
      'cars',
      car.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace, 
    );
  }

  static Future<int> updateCar(Car car) async {
    final db = await database;
    return await db.update(
      'cars',
      car.toMap(),
      where: 'id = ?',
      whereArgs: [car.id],
    );
  }

  static Future<int> deleteCar(int id) async {
    final db = await database;
    return await db.delete(
      'cars',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // --- CRUD ORDERS ---

  static Future<int> insertOrder(Order order) async {
    final db = await database;
    final data = order.toMap();
    data.remove('id'); 

    return await db.insert(
      'orders',
      data,
      conflictAlgorithm: ConflictAlgorithm.abort, 
    );
  }

  static Future<List<Order>> getOrders() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = 
        await db.query('orders', orderBy: 'id DESC');
    return List.generate(maps.length, (i) => Order.fromMap(maps[i]));
  }

  static Future<int> deleteOrder(int id) async {
    final db = await database;
    return await db.delete(
      'orders',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}