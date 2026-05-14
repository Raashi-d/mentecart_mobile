// Equatable lets BLoC compare events properly
import 'package:equatable/equatable.dart';

// Base class — all auth events extend this
abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Fired when user submits login form
class LoginRequested extends AuthEvent {
  final String email;
  final String password;

  LoginRequested({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

// Fired when user submits signup form
class SignupRequested extends AuthEvent {
  final String name;
  final String email;
  final String password;

  SignupRequested({
    required this.name,
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [name, email, password];
}

// Fired when user taps logout
class LogoutRequested extends AuthEvent {}
