import 'OrderItem.dart';

class OrderModel {
  final String orderID;
  final double totalPrice;
  final String orderDate; // You can change to DateTime if needed
  final int orderNumber;
  final String status;
  final List<OrderItem> items;

  OrderModel({
    required this.orderID,
    required this.totalPrice,
    required this.orderDate,
    required this.orderNumber,
    required this.items,
    required this.status
  });

  Map<String, dynamic> toMap() {
    return {
      'orderID': orderID,
      'totalPrice': totalPrice,
      'orderDate': orderDate,
      'orderNumber': orderNumber,
      'items': items.map((e) => e.toMap()).toList(),
      'status': status,
    };
  }

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    final items = (map['items'] as List<dynamic>?)
        ?.map((e) => OrderItem.fromMap(e as Map<String, dynamic>))
        .toList()
        ?? [];
    return OrderModel(

      orderID: map['orderID'] ?? '',
      totalPrice: (map['totalPrice'] as num).toDouble(),
      orderDate: map['orderDate'] ?? '',
      orderNumber: map['orderNumber'] ?? 0,
      items: items,
      status: map['status'] ?? '',
    );
  }
}