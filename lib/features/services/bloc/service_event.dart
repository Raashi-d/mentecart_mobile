import 'package:equatable/equatable.dart';

abstract class ServiceEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Fired when services screen loads or filter changes
class LoadServices extends ServiceEvent {
  final String? category;
  final String? search;

  LoadServices({this.category, this.search});

  @override
  List<Object?> get props => [category, search];
}

// Fired when user taps a service card
class LoadServiceDetail extends ServiceEvent {
  final String serviceId;

  LoadServiceDetail({required this.serviceId});

  @override
  List<Object?> get props => [serviceId];
}
