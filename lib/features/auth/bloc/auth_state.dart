import 'package:equatable/equatable.dart';
import '../models/user_model.dart';

// Base class — all auth states extend this
abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

// Initial state — nothing happening
class AuthInitial extends AuthState {}

// Loading state — show spinner
class AuthLoading extends AuthState {}

// Success state — user logged in
class AuthSuccess extends AuthState {
  final UserModel user;

  AuthSuccess({required this.user});

  @override
  List<Object?> get props => [user];
}

// Error state — show error message
class AuthError extends AuthState {
  final String message;

  AuthError({required this.message});

  @override
  List<Object?> get props => [message];
}

// Logged out state
class AuthLoggedOut extends AuthState {}
