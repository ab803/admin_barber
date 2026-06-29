import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/Models/offersModel.dart';

class OffersRepo {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String collectionName = "offers";

  /// ✅ Add new offer
  Future<void> addOffer(OfferModel offer) async {
    try {
      await _firestore.collection(collectionName).add(offer.toMap());
    } catch (e) {
      throw Exception("❌ Failed to add offer: $e");
    }
  }

  /// ✅ Get all offers (Stream)
  Stream<List<OfferModel>> getOffers() {
    return _firestore.collection(collectionName).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return OfferModel.fromFirestore(doc.data(), doc.id);
      }).toList();
    });
  }

  /// ✅ Get a single offer by ID
  Future<OfferModel?> getOfferById(String offerId) async {
    try {
      final doc =
      await _firestore.collection(collectionName).doc(offerId).get();
      if (doc.exists) {
        return OfferModel.fromFirestore(doc.data()!, doc.id);
      }
      return null;
    } catch (e) {
      throw Exception("❌ Failed to get offer: $e");
    }
  }

  /// ✅ Update offer
  Future<void> updateOffer(String offerId, OfferModel offer) async {
    try {
      await _firestore
          .collection(collectionName)
          .doc(offerId)
          .update(offer.toMap());
    } catch (e) {
      throw Exception("❌ Failed to update offer: $e");
    }
  }

  /// ✅ Delete offer
  Future<void> deleteOffer(String offerId) async {
    try {
      await _firestore.collection(collectionName).doc(offerId).delete();
    } catch (e) {
      throw Exception("❌ Failed to delete offer: $e");
    }
  }
}
