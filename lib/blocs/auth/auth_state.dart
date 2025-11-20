import 'package:equatable/equatable.dart';
import 'package:task_manager/data/models/user_model.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthAuthenticated extends AuthState {
  final UserModel user;

  const AuthAuthenticated({required this.user});

  @override
  List get props => [user];
}

class AuthUnauthenticated extends AuthState {}

class AuthError extends AuthState {
  final String message;

  const AuthError({required this.message});

  @override
  List get props => [message];
}