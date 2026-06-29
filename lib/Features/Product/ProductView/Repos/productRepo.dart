import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/Models/ProductModel.dart';

class ProductRepository {
  final FirebaseFirestore firestore;

  ProductRepository({required this.firestore});

  /// Firestore collection reference for products
  CollectionReference<Map<String, dynamic>> get productsCollection =>
      firestore.collection('products');

  /// Add a new product
  Future<void> addProduct(ProductModel product) async {
    await productsCollection.doc(product.productID).set(product.toMap());
  }
  /// Update a product
  Future<void> updateProduct(ProductModel product) async {
    await productsCollection.doc(product.productID).update(product.toMap());
  }

  /// Fetch all products
  Future<List<ProductModel>> getProducts() async {
    final snapshot = await productsCollection.get();
    return snapshot.docs
        .map((doc) => ProductModel.fromMap(doc.data()))
        .toList();
  }

  /// Delete a product by ID
  Future<void> deleteProduct(String productId) async {
    await productsCollection.doc(productId).delete();
  }
}
