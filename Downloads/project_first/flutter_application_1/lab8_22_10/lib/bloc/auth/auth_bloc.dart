import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthSubmitted>(_onAuthSubmitted);
  }

  bool _isValidPassword(String password) {
    // Минимум 8 символов
    if (password.length < 8) return false;

    // Хотя бы одна цифра ИЛИ спецсимвол
    final hasDigit = RegExp(r'\d').hasMatch(password);
    final hasSpecial = RegExp(r'[!@#\$%^&*(),.?":{}|<>_\-]').hasMatch(password);

    return hasDigit || hasSpecial;
  }

  Future<void> _onAuthSubmitted(
    AuthSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    await Future.delayed(const Duration(seconds: 1));

    if (event.email.isEmpty) {
      emit(AuthFailure('Email cannot be empty'));
      return;
    }

    if (!_isValidPassword(event.password)) {
      emit(AuthFailure(
          'Password must be at least 8 characters and contain a digit or a special symbol'));
      return;
    }

    // Если всё ок — сохраняем логин
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('user_email', event.email);

    emit(AuthSuccess());
  }
}
