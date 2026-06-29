import 'package:bloc/bloc.dart';
import '../../../../../core/Utilities/get_it.dart';
import '../../Repos/productRepo.dart';
import 'product_management_state.dart';

class ProductManagementCubit extends Cubit<ProductManagementState> {
  final ProductRepository _repo = sl<ProductRepository>();

  ProductManagementCubit() : super(ProductManagementInitial());

  /// Fetch products from Firestore
  Future<void> fetchProducts() async {
    emit(ProductManagementLoading());
    try {
      final products = await _repo.getProducts();
      emit(ProductManagementLoaded(products));
    } catch (e) {
      emit(ProductManagementError(e.toString()));
    }
  }

  /// Delete product
  Future<void> deleteProduct(String productID) async {
    try {
      await _repo.deleteProduct(productID);
      fetchProducts(); // refresh list
    } catch (e) {
      emit(ProductManagementError(e.toString()));
    }
  }
}
