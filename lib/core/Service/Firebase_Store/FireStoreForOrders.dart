import 'package:cloud_firestore/cloud_firestore.dart';
import '../../Models/OrderModel.dart';


class FireStoreForOrdersService {
  final FirebaseFirestore firestore;

  FireStoreForOrdersService({required this.firestore});

  /// Reference to `orders` collection
  CollectionReference<Map<String, dynamic>> get ordersCollection =>
      firestore.collection('orders');

  /// Add a new order (auto-generates orderID)
  Future<String> addOrder(OrderModel order) async {
    final docRef = ordersCollection.doc(); // Auto-generated ID

    final newOrder = OrderModel(
      orderID: docRef.id,
      totalPrice: order.totalPrice,
      orderDate: order.orderDate,
      orderNumber: order.orderNumber,
      status: order.status,
      items: order.items,
    );

    await docRef.set(newOrder.toMap());
    return docRef.id; // return generated orderID
  }

  /// Get an order by ID
  Future<OrderModel?> getOrderById(String orderID) async {
    final doc = await ordersCollection.doc(orderID).get();
    if (doc.exists) {
      return OrderModel.fromMap(doc.data()!);
    }
    return null;
  }

  /// Get all orders
  Future<List<OrderModel>> getAllOrders() async {
    final querySnapshot = await ordersCollection.get();
    return querySnapshot.docs
        .map((doc) => OrderModel.fromMap(doc.data()))
        .toList();
  }

  /// Update order status
  Future<void> updateOrderStatus(String orderID, String status) async {
    await ordersCollection.doc(orderID).update({'status': status});
  }

  /// Delete an order
  Future<void> deleteOrder(String orderID) async {
    await ordersCollection.doc(orderID).delete();
  }
}
