import '../data/app_data.dart';
class OrderModel {
  final List products;
  final double total;
  final DateTime date;

  OrderModel({
    required this.products,
    required this.total,
    required this.date,
  });
}