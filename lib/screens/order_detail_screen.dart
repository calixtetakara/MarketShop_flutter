import 'package:flutter/material.dart';
import '../models/order.dart';
import '../utils/formatters.dart';

class OrderDetailScreen extends StatelessWidget {
  const OrderDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final order = ModalRoute.of(context)!.settings.arguments as Order;

    return Scaffold(
      appBar: AppBar(title: Text('Commande ${order.orderNumber}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Date : ${formatDate(order.date)}'),
            Text('Client : ${order.userName}'),
            Text('Téléphone : ${order.phone}'),
            Text('Adresse : ${order.address}, ${order.city}'),
            const Divider(),
            const Text('Articles :', style: TextStyle(fontWeight: FontWeight.bold)),
            ...order.items.map((item) => Text('${item.quantity} x ${item.title} : ${formatPrice(item.price * item.quantity)}')),
            const Divider(),
            Text('Total : ${formatPrice(order.total)}', style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}