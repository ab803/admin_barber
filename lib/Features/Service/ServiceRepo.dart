import '../../core/Models/ServiceModel.dart';
import '../../core/Service/Firebase_Store/FireStoreForServices.dart';


class ServiceRepo {
  final FireStoreForService _firestoreService;

  ServiceRepo(this._firestoreService);

  /// ✅ Get all services
  Future<List<ServiceModel>> getServices() {
    return _firestoreService.getServices();
  }

  /// ✅ Add new service
  Future<void> addService(ServiceModel service) {
    return _firestoreService.addService(service);
  }

  /// ✅ Update service
  Future<void> updateService(ServiceModel service) {
    return _firestoreService.updateService(service);
  }

  /// ✅ Delete service
  Future<void> deleteService(String serviceId) {
    return _firestoreService.deleteService(serviceId);
  }
}
