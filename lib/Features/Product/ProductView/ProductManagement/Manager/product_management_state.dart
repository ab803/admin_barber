import 'package:meta/meta.dart';
import '../../../../../core/Models/ProductModel.dart';

@immutable
sealed class ProductManagementState {}

final class ProductManagementInitial extends ProductManagementState {}

final class ProductManagementLoading extends ProductManagementState {}

final class ProductManagementLoaded extends ProductManagementState {
  final List<ProductModel> products;
  ProductManagementLoaded(this.products);
}

final class ProductManagementError extends ProductManagementState {
  final String message;
  ProductManagementError(this.message);
}
