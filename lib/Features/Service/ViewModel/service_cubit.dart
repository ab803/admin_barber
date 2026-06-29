import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/Models/ServiceModel.dart';
import '../ServiceRepo.dart';
import 'service_state.dart';


class ServiceCubit extends Cubit<ServiceState> {
  final ServiceRepo _serviceRepo;

  ServiceCubit(this._serviceRepo) : super(ServiceInitial());

  /// ✅ Load all services
  Future<void> loadServices() async {
    emit(ServiceLoading());
    try {
      final services = await _serviceRepo.getServices();
      emit(ServiceLoaded(services));
    } catch (e) {
      emit(ServiceError("Failed to load services: $e"));
    }
  }

  /// ✅ Add new service
  Future<void> addService(ServiceModel service) async {
    try {
      await _serviceRepo.addService(service);
      loadServices(); // refresh list
    } catch (e) {
      emit(ServiceError("Failed to add service: $e"));
    }
  }

  /// ✅ Update service
  Future<void> updateService(ServiceModel service) async {
    try {
      await _serviceRepo.updateService(service);
      loadServices(); // refresh list
    } catch (e) {
      emit(ServiceError("Failed to update service: $e"));
    }
  }

  /// ✅ Delete service
  Future<void> deleteService(String serviceId) async {
    try {
      await _serviceRepo.deleteService(serviceId);
      loadServices(); // refresh list
    } catch (e) {
      emit(ServiceError("Failed to delete service: $e"));
    }
  }
}
