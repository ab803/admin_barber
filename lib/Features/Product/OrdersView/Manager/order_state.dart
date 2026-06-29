import 'package:equatable/equatable.dart';
import '../../../../core/Models/OrderModel.dart';


abstract class OrderState extends Equatable {
  @override
  List<Object?> get props => [];
}

class OrderInitial extends OrderState {}

class OrderLoading extends OrderState {}

class OrderLoaded extends OrderState {
  final List<OrderModel> orders;
  OrderLoaded(this.orders);

  @override
  List<Object?> get props => [orders];
}

class OrderError extends OrderState {
  final String message;
  OrderError(this.message);

  @override
  List<Object?> get props => [message];
}

class OrderAdded extends OrderState {
  final String orderId;
  OrderAdded(this.orderId);

  @override
  List<Object?> get props => [orderId];
}

class OrderStatusUpdated extends OrderState {}
class OrderDeleted extends OrderState {}
