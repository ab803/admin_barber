import 'package:cloud_firestore/cloud_firestore.dart';
import '../../Models/ProductModel.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String collectionPath = 'products';

  /// Add new product
  Future<void> addProduct(ProductModel product) async {
    try {
      await _db
          .collection(collectionPath)
          .doc(product.productID)
          .set(product.toMap());  // <-- changed here
    } catch (e) {
      throw Exception('Error adding product: $e');
    }
  }

  /// Get all products
  Future<List<ProductModel>> getProducts() async {
    try {
      QuerySnapshot snapshot = await _db.collection(collectionPath).get();
      return snapshot.docs.map((doc) {
        return ProductModel.fromMap(doc.data() as Map<String, dynamic>);  // <-- changed here
      }).toList();
    } catch (e) {
      throw Exception('Error fetching products: $e');
    }
  }

  /// Update a product
  Future<void> updateProduct(ProductModel product) async {
    try {
      await _db
          .collection(collectionPath)
          .doc(product.productID)
          .update(product.toMap());  // <-- changed here
    } catch (e) {
      throw Exception('Error updating product: $e');
    }
  }

  /// Delete a product
  Future<void> deleteProduct(String productID) async {
    try {
      await _db.collection(collectionPath).doc(productID).delete();
    } catch (e) {
      throw Exception('Error deleting product: $e');
    }
  }

  /// Stream products in real-time
  Stream<List<ProductModel>> streamProducts() {
    return _db.collection(collectionPath).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return ProductModel.fromMap(doc.data() as Map<String, dynamic>);  // <-- changed here
      }).toList();
    });
  }
}
