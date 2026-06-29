import 'package:cloud_firestore/cloud_firestore.dart';
import '../../Models/ServiceModel.dart';

class FireStoreForService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = "Service";

  // ✅ Get all services
  Future<List<ServiceModel>> getServices() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection(_collection).get();
      return snapshot.docs
          .map((doc) => ServiceModel.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    } catch (e) {
      throw Exception("Failed to load services: $e");
    }
  }

  // ✅ Add new service
  Future<void> addService(ServiceModel service) async {
    try {
      await _firestore.collection(_collection).add(service.toMap());
    } catch (e) {
      throw Exception("Failed to add service: $e");
    }
  }

  // ✅ Update service
  Future<void> updateService(ServiceModel service) async {
    try {
      await _firestore.collection(_collection).doc(service.id).update(service.toMap());
    } catch (e) {
      throw Exception("Failed to update service: $e");
    }
  }

  // ✅ Delete service
  Future<void> deleteService(String serviceId) async {
    try {
      await _firestore.collection(_collection).doc(serviceId).delete();
    } catch (e) {
      throw Exception("Failed to delete service: $e");
    }
  }
}
