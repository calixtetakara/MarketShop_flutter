import 'package:intl/intl.dart';

String formatPrice(double price) {
  final formatter = NumberFormat.currency(locale: 'fr_FR', symbol: '€', decimalDigits: 2);
  return formatter.format(price);
}

String formatDate(DateTime date) {
  return DateFormat('dd/MM/yyyy').format(date);
}