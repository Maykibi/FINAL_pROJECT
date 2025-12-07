import 'package:equatable/equatable.dart';

/// Все события для AuthBloc
abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

/// Пользователь нажал кнопку "Login"
class AuthSubmitted extends AuthEvent {
  final String email;
  final String password;

  AuthSubmitted(this.email, this.password);

  @override
  List<Object?> get props => [email, password];
}
