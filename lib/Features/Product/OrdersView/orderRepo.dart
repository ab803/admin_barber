import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/Models/OrderModel.dart';
import '../../../core/Service/Firebase_Store/FireStoreForOrders.dart';


class OrderRepository {
  final FireStoreForOrdersService _orderService;

  OrderRepository({FirebaseFirestore? firestore})
      : _orderService = FireStoreForOrdersService(
    firestore: firestore ?? FirebaseFirestore.instance,
  );

  /// Add order
  Future<String> addOrder(OrderModel order) {
    return _orderService.addOrder(order);
  }

  /// Get single order
  Future<OrderModel?> getOrderById(String orderID) {
    return _orderService.getOrderById(orderID);
  }

  /// Get all orders
  Future<List<OrderModel>> getAllOrders() {
    return _orderService.getAllOrders();
  }

  /// Update status
  Future<void> updateOrderStatus(String orderID, String status) {
    return _orderService.updateOrderStatus(orderID, status);
  }

  /// Delete order
  Future<void> deleteOrder(String orderID) {
    return _orderService.deleteOrder(orderID);
  }

  /// 🔥 Real-time stream of all orders
  Stream<List<OrderModel>> streamOrders() {
    return _orderService.ordersCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => OrderModel.fromMap(doc.data())).toList();
    });
  }
}
