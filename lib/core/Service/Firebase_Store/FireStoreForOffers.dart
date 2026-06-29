import 'package:cloud_firestore/cloud_firestore.dart';

class FireStoreForOffers {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String collectionName = "offers";

  /// ✅ Add new offer
  Future<void> addOffer(Map<String, dynamic> offerData) async {
    try {
      await _firestore.collection(collectionName).add(offerData);
    } catch (e) {
      throw Exception("Failed to add offer: $e");
    }
  }

  /// ✅ Get all offers
  Stream<QuerySnapshot> getOffers() {
    return _firestore.collection(collectionName).snapshots();
  }

  /// ✅ Update offer
  Future<void> updateOffer(String offerId, Map<String, dynamic> updatedData) async {
    try {
      await _firestore.collection(collectionName).doc(offerId).update(updatedData);
    } catch (e) {
      throw Exception("Failed to update offer: $e");
    }
  }

  /// ✅ Delete offer
  Future<void> deleteOffer(String offerId) async {
    try {
      await _firestore.collection(collectionName).doc(offerId).delete();
    } catch (e) {
      throw Exception("Failed to delete offer: $e");
    }
  }
}
