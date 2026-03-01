// lib/views/auth/login_view.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_theme.dart';
import '../../core/dev_config.dart'; // ← dev mode flag
import '../../viewmodels/auth_viewmodel.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    // ── DEV MODE: skip API, navigate directly ─────────────
    if (kDevMode) {
      Navigator.pushReplacementNamed(context, '/role-selection');
      return;
    }
    // ── PROD MODE: real API call ────────────────────────────
    final vm = context.read<AuthViewModel>();
    await vm.login(
      email: _emailCtrl.text.trim(),
      password: _passwordCtrl.text,
    );
    if (!mounted) return;
    if (vm.status == AuthStatus.success) {
      Navigator.pushReplacementNamed(context, '/role-selection');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SahelColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
              horizontal: SahelSpacing.lg, vertical: SahelSpacing.xxl),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo mark
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: SahelColors.primary,
                    borderRadius: BorderRadius.circular(SahelRadius.card),
                  ),
                  child: const Icon(Icons.storefront_rounded,
                      color: SahelColors.accent, size: 30),
                ),
                const SizedBox(height: SahelSpacing.xl),
                Text('Bienvenue', style: SahelTextStyles.displayMedium),
                const SizedBox(height: SahelSpacing.sm),
                Text('Connectez-vous à votre compte',
                    style: SahelTextStyles.bodyLarge
                        .copyWith(color: SahelColors.textSecondary)),
                const SizedBox(height: SahelSpacing.xl),

                // Email
                TextFormField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Entrez votre email';
                    if (!v.contains('@')) return 'Email invalide';
                    return null;
                  },
                ),
                const SizedBox(height: SahelSpacing.md),

                // Password
                TextFormField(
                  controller: _passwordCtrl,
                  obscureText: _obscure,
                  decoration: InputDecoration(
                    labelText: 'Mot de passe',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(_obscure
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined),
                      onPressed: () => setState(() => _obscure = !_obscure),
                    ),
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty)
                      return 'Entrez votre mot de passe';
                    if (v.length < 6) return 'Minimum 6 caractères';
                    return null;
                  },
                ),
                const SizedBox(height: SahelSpacing.xl),

                // Error
                Consumer<AuthViewModel>(builder: (_, vm, __) {
                  if (vm.errorMessage != null) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: SahelSpacing.md),
                      padding: const EdgeInsets.all(SahelSpacing.md),
                      decoration: BoxDecoration(
                        color: SahelColors.error.withAlpha(20),
                        borderRadius: BorderRadius.circular(SahelRadius.input),
                        border:
                            Border.all(color: SahelColors.error.withAlpha(80)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.error_outline,
                              color: SahelColors.error, size: 18),
                          const SizedBox(width: SahelSpacing.sm),
                          Expanded(
                            child: Text(vm.errorMessage!,
                                style: SahelTextStyles.bodySmall
                                    .copyWith(color: SahelColors.error)),
                          ),
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                }),

                // Login button
                Consumer<AuthViewModel>(builder: (_, vm, __) {
                  return ElevatedButton(
                    onPressed: vm.isLoading ? null : _submit,
                    child: vm.isLoading
                        ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                                strokeWidth: 2.5, color: SahelColors.accent),
                          )
                        : const Text('Se connecter'),
                  );
                }),
                const SizedBox(height: SahelSpacing.md),

                // Register link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Pas encore de compte ?",
                        style: SahelTextStyles.bodyMedium
                            .copyWith(color: SahelColors.textSecondary)),
                    TextButton(
                      onPressed: () =>
                          Navigator.pushReplacementNamed(context, '/register'),
                      child: const Text("S'inscrire",
                          style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: SahelColors.accent)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
