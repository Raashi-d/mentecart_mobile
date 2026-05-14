import 'package:equatable/equatable.dart';
import '../models/service_model.dart';

abstract class ServiceState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ServiceInitial extends ServiceState {}

class ServiceLoading extends ServiceState {}

// Holds the list of services
class ServicesLoaded extends ServiceState {
  final List<ServiceModel> services;
  final bool hasMore;

  ServicesLoaded({required this.services, required this.hasMore});

  @override
  List<Object?> get props => [services, hasMore];
}

// Holds a single service detail
class ServiceDetailLoaded extends ServiceState {
  final ServiceModel service;

  ServiceDetailLoaded({required this.service});

  @override
  List<Object?> get props => [service];
}

class ServiceError extends ServiceState {
  final String message;

  ServiceError({required this.message});

  @override
  List<Object?> get props => [message];
}
