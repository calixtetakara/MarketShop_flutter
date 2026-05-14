import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/cart_item.dart';
import '../models/order.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'marketshop.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE cart(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            productId INTEGER,
            title TEXT,
            price REAL,
            quantity INTEGER,
            image TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE orders(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            orderNumber TEXT,
            date TEXT,
            total REAL,
            itemsJson TEXT,
            userName TEXT,
            phone TEXT,
            address TEXT,
            city TEXT
          )
        ''');
      },
    );
  }

  // Panier
  Future<List<CartItem>> getCartItems() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('cart');
    return maps.map((map) => CartItem.fromMap(map)).toList();
  }

  Future<int> insertCartItem(CartItem item) async {
    final db = await database;
    // On retire l'id pour laisser l'auto-incrémentation
    final map = Map<String, dynamic>.from(item.toMap());
    map.remove('id');
    return await db.insert('cart', map);
  }

  Future<int> updateCartItem(CartItem item) async {
    final db = await database;
    return await db.update('cart', item.toMap(), where: 'id = ?', whereArgs: [item.id]);
  }

  Future<void> deleteCartItem(int id) async {
    final db = await database;
    await db.delete('cart', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> clearCart() async {
    final db = await database;
    await db.delete('cart');
  }

  // Commandes
  Future<List<Order>> getOrders() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('orders', orderBy: 'date DESC');
    return maps.map((map) {
      List<CartItem> items = [];
      try {
        List<dynamic> decoded = json.decode(map['itemsJson']);
        items = decoded.map((i) => CartItem.fromMap(i)).toList();
      } catch (e) {}
      return Order(
        id: map['id'],
        orderNumber: map['orderNumber'],
        date: DateTime.parse(map['date']),
        total: map['total'],
        items: items,
        userName: map['userName'],
        phone: map['phone'],
        address: map['address'],
        city: map['city'],
      );
    }).toList();
  }

  Future<int> insertOrder(Order order) async {
    final db = await database;
    return await db.insert('orders', {
      'orderNumber': order.orderNumber,
      'date': order.date.toIso8601String(),
      'total': order.total,
      'itemsJson': json.encode(order.items.map((i) => i.toMap()).toList()),
      'userName': order.userName,
      'phone': order.phone,
      'address': order.address,
      'city': order.city,
    });
  }
}