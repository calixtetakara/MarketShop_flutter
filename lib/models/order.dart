import 'cart_item.dart';

class Order {
  final int id;
  final String orderNumber;
  final DateTime date;
  final double total;
  final List<CartItem> items;
  final String userName;
  final String phone;
  final String address;
  final String city;

  Order({
    required this.id,
    required this.orderNumber,
    required this.date,
    required this.total,
    required this.items,
    required this.userName,
    required this.phone,
    required this.address,
    required this.city,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'orderNumber': orderNumber,
      'date': date.toIso8601String(),
      'total': total,
      'itemsJson': items.map((i) => i.toMap()).toList().toString(), // simplifié, on stockera en JSON
      'userName': userName,
      'phone': phone,
      'address': address,
      'city': city,
    };
  }
}