import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:lab8_22_10/constants/app_colors.dart';
import 'package:lab8_22_10/constants/text_styles_value.dart';

import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_event.dart';
import '../../bloc/auth/auth_state.dart';
import '../widgets/language_switcher.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _validateEmail(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) {
      return 'validation_email_empty'.tr();
    }
    if (!v.contains('@')) {
      return 'validation_email_format'.tr();
    }
    return null;
  }

  String? _validatePassword(String? value) {
    final password = value ?? '';

    if (password.isEmpty) {
      return 'validation_password_empty'.tr();
    }
    if (password.length < 8) {
      return 'validation_password_short'.tr();
    }

    final hasDigit = RegExp(r'\d').hasMatch(password);
    final hasSpecial =
        RegExp(r'[!@#\$%^&*(),.?":{}|<>_\-]').hasMatch(password);

    if (!hasDigit && !hasSpecial) {
      return 'validation_password_invalid'.tr();
    }

    return null;
  }

  void _submit() {
    if (_formKey.currentState?.validate() != true) return;

    context.read<AuthBloc>().add(
          AuthSubmitted(
            _emailController.text.trim(),
            _passwordController.text.trim(),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'app_title'.tr(),
          style: AppTextStyles.px12blue.copyWith(fontSize: 18),
        ),
        actions: const [LanguageSwitcher()],
      ),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            Navigator.pushReplacementNamed(context, '/news');
          } else if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const Icon(Icons.sports_soccer,
                      size: 80, color: Colors.green),
                  const SizedBox(height: 16),
                  Text(
                    'login_title'.tr(),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.px12blue.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Email
                        TextFormField(
                          controller: _emailController,
                          decoration: InputDecoration(
                            labelText: 'email'.tr(),
                            labelStyle: AppTextStyles.superSmall,
                            border: const OutlineInputBorder(),
                          ),
                          validator: _validateEmail,
                        ),
                        const SizedBox(height: 16),

                        // Password
                        TextFormField(
                          controller: _passwordController,
                          obscureText: true,
                          decoration: InputDecoration(
                            labelText: 'password'.tr(),
                            labelStyle: AppTextStyles.superSmall,
                            helperText: 'helper_password'.tr(),
                            helperStyle: AppTextStyles.superSmall,
                            border: const OutlineInputBorder(),
                          ),
                          validator: _validatePassword,
                        ),
                        const SizedBox(height: 24),

                        BlocBuilder<AuthBloc, AuthState>(
                          builder: (context, state) {
                            if (state is AuthLoading) {
                              return const CircularProgressIndicator();
                            }
                            return SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: _submit,
                                child: Text(
                                  'login'.tr(),
                                  style: AppTextStyles.px12blue
                                      .copyWith(color: Colors.white),
                                ),
                              ),
                            );
                          },
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
