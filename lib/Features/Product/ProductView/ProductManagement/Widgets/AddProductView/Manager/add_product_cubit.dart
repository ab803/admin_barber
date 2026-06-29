import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../../core/Models/ProductModel.dart';
import '../../../../Repos/productRepo.dart';
import 'add_product_state.dart';

class AddProductCubit extends Cubit<AddProductState> {
  final ProductRepository productRepository;

  AddProductCubit({required this.productRepository})
      : super(AddProductInitial());

  Future<void> addProduct({
    required String status,
    required String name,
    required double price,
    required String description,
    required String imgUrl,
    required String Category,
  }) async {
    // Basic validation
    if (name.isEmpty) {
      emit(const AddProductFailure('Product name cannot be empty.'));
      return;
    }
    if (price <= 0) {
      emit(const AddProductFailure('Price must be greater than zero.'));
      return;
    }
    if (description.isEmpty) {
      emit(const AddProductFailure('Description cannot be empty.'));
      return;
    }
    if (imgUrl.isEmpty) {
      emit(const AddProductFailure('Image URL cannot be empty.'));
      return;
    }

    emit(AddProductLoading());

    try {
      // Generate Firestore doc ID
      final docRef = productRepository.productsCollection.doc();

      final product = ProductModel(
        productID: docRef.id,
        productName: name,
        productPrice: price,
        productDescription: description,
        imgUrl: imgUrl,
        ProductCategory: Category,
        ProductStatus: '' ,
      );

      // Use repository method to add product
      await productRepository.addProduct(product);

      emit(AddProductSuccess());
    } catch (e) {
      emit(AddProductFailure(e.toString()));
    }
  }
}
