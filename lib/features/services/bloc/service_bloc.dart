import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/service_repository.dart';
import 'service_event.dart';
import 'service_state.dart';

class ServiceBloc extends Bloc<ServiceEvent, ServiceState> {
  final ServiceRepository _serviceRepository;

  ServiceBloc({required ServiceRepository serviceRepository})
      : _serviceRepository = serviceRepository,
        super(ServiceInitial()) {
    on<LoadServices>(_onLoadServices);
    on<LoadServiceDetail>(_onLoadServiceDetail);
  }

  Future<void> _onLoadServices(
    LoadServices event,
    Emitter<ServiceState> emit,
  ) async {
    emit(ServiceLoading());
    try {
      final result = await _serviceRepository.getServices(
        category: event.category,
        search: event.search,
      );
      emit(ServicesLoaded(
        services: result['services'],
        hasMore: result['hasMore'],
      ));
    } catch (e) {
      emit(ServiceError(message: e.toString()));
    }
  }

  Future<void> _onLoadServiceDetail(
    LoadServiceDetail event,
    Emitter<ServiceState> emit,
  ) async {
    emit(ServiceLoading());
    try {
      final service = await _serviceRepository.getServiceById(event.serviceId);
      emit(ServiceDetailLoaded(service: service));
    } catch (e) {
      emit(ServiceError(message: e.toString()));
    }
  }
}
