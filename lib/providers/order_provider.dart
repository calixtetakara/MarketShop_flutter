import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/cart_item.dart';
import '../data/repositories/order_repository.dart';

class OrderProvider extends ChangeNotifier {
  final OrderRepository repository;
  List<Order> _orders = [];

  OrderProvider(this.repository) {
    loadOrders();
  }

  List<Order> get orders => _orders;

  Future<void> loadOrders() async {
    _orders = await repository.getOrders();
    notifyListeners();
  }

  Future<void> placeOrder({
    required List<CartItem> items,
    required double total,
    required String userName,
    required String phone,
    required String address,
    required String city,
  }) async {
    final order = Order(
      id: DateTime.now().millisecondsSinceEpoch,
      orderNumber: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
      date: DateTime.now(),
      total: total,
      items: items,
      userName: userName,
      phone: phone,
      address: address,
      city: city,
    );
    await repository.saveOrder(order);
    _orders.insert(0, order);
    notifyListeners();
  }
}