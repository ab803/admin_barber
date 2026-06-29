import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:adminbarber/core/Models/ProductModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'edit_product_state.dart';

class EditProductCubit extends Cubit<EditProductState> {
  final CollectionReference productsCollection;

  EditProductCubit({required this.productsCollection}) : super(EditProductInitial());

  Future<void> updateProduct(ProductModel product) async {
    emit(EditProductLoading());

    try {
      await productsCollection.doc(product.productID).update(product.toMap());
      emit(EditProductSuccess());
    } catch (e) {
      emit(EditProductFailure(e.toString()));
    }
  }
}
