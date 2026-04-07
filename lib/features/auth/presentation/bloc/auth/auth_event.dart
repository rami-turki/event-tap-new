import 'package:equatable/equatable.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

/// Session check from cache (app start, after logout, after login).
final class AuthCheckRequested extends AuthEvent {
  const AuthCheckRequested();
}

final class AuthLoginSubmitted extends AuthEvent {
  const AuthLoginSubmitted({required this.email, required this.password});

  final String email;
  final String password;

  @override
  List<Object?> get props => [email, password];
}

final class AuthRegisterSubmitted extends AuthEvent {
  const AuthRegisterSubmitted({
    required this.fullName,
    required this.password,
    required this.cpassword,
    required this.birthDate,
    required this.email,
    required this.sex,
  });

  final String fullName;
  final String password;
  final String cpassword;
  final String birthDate;
  final String email;
  final int sex;

  @override
  List<Object?> get props =>
      [fullName, password, cpassword, birthDate, email, sex];
}
