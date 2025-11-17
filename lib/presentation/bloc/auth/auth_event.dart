import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

/// Triggered on login button press
class LoginRequested extends AuthEvent {
  final String email;
  final String password;

  const LoginRequested({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

/// Triggered on logout
class LogoutRequested extends AuthEvent {}

/// Triggered on app start to check if user is already logged in
class CheckAuthEvent extends AuthEvent {}
