import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/Models/OrderModel.dart';
import '../orderRepo.dart';
import 'order_state.dart';


class OrderCubit extends Cubit<OrderState> {
  final OrderRepository orderRepository;

  OrderCubit(this.orderRepository) : super(OrderInitial());

  /// Load all orders
  Future<void> loadOrders() async {
    emit(OrderLoading());
    try {
      final orders = await orderRepository.getAllOrders();
      emit(OrderLoaded(orders));
    } catch (e) {
      emit(OrderError(e.toString()));
    }
  }

  /// Add new order
  Future<void> addOrder(OrderModel order) async {
    emit(OrderLoading());
    try {
      final orderId = await orderRepository.addOrder(order);
      emit(OrderAdded(orderId));
      await loadOrders(); // refresh orders
    } catch (e) {
      emit(OrderError(e.toString()));
    }
  }

  /// Update order status
  Future<void> updateOrderStatus(String orderID, String status) async {
    try {
      await orderRepository.updateOrderStatus(orderID, status);
      emit(OrderStatusUpdated());
      await loadOrders();
    } catch (e) {
      emit(OrderError(e.toString()));
    }
  }

  /// Delete an order
  Future<void> deleteOrder(String orderID) async {
    try {
      await orderRepository.deleteOrder(orderID);
      emit(OrderDeleted());
      await loadOrders();
    } catch (e) {
      emit(OrderError(e.toString()));
    }
  }

  /// Stream real-time orders
  void streamOrders() {
    emit(OrderLoading());
    try {
      orderRepository.streamOrders().listen((orders) {
        emit(OrderLoaded(orders));
      });
    } catch (e) {
      emit(OrderError(e.toString()));
    }
  }
}
