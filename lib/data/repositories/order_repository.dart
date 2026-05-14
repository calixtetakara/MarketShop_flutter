import '../database_helper.dart';
import '../../models/order.dart';

class OrderRepository {
  final DatabaseHelper dbHelper;

  OrderRepository(this.dbHelper);

  Future<List<Order>> getOrders() => dbHelper.getOrders();
  Future<void> saveOrder(Order order) => dbHelper.insertOrder(order);
}