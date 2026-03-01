// lib/views/auth/register_view.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import '../../core/app_theme.dart';
import '../../core/dev_config.dart'; // ← dev mode flag
import '../../viewmodels/auth_viewmodel.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _formKey = GlobalKey<FormState>();
  final _nomCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  PhoneNumber _phoneNumber = PhoneNumber(isoCode: 'DZ');
  bool _obscure = true;
  bool _phoneValid = false;

  @override
  void dispose() {
    _nomCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    // ── DEV MODE: skip everything, navigate directly ──────
    if (kDevMode) {
      Navigator.pushReplacementNamed(context, '/role-selection');
      return;
    }
    // ── PROD MODE: full validation + real API call ─────────
    if (!_formKey.currentState!.validate()) return;
    if (!_phoneValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Numéro de téléphone invalide')),
      );
      return;
    }

    final vm = context.read<AuthViewModel>();
    await vm.register(
      nom: _nomCtrl.text.trim(),
      tel: _phoneNumber.phoneNumber ?? _phoneCtrl.text.trim(),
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
              horizontal: SahelSpacing.lg, vertical: SahelSpacing.xl),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios_rounded),
                  onPressed: () => Navigator.maybePop(context),
                  padding: EdgeInsets.zero,
                ),
                const SizedBox(height: SahelSpacing.md),
                Text('Créer un compte', style: SahelTextStyles.displayMedium),
                const SizedBox(height: SahelSpacing.sm),
                Text('Rejoignez Sahel dès maintenant',
                    style: SahelTextStyles.bodyLarge
                        .copyWith(color: SahelColors.textSecondary)),
                const SizedBox(height: SahelSpacing.xl),

                // Nom
                TextFormField(
                  controller: _nomCtrl,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Nom complet',
                    prefixIcon: Icon(Icons.person_outline_rounded),
                  ),
                  validator: (v) =>
                      (v == null || v.isEmpty) ? 'Entrez votre nom' : null,
                ),
                const SizedBox(height: SahelSpacing.md),

                // Phone — mandatory for dialer feature
                Container(
                  decoration: BoxDecoration(
                    color: SahelColors.surfaceVar,
                    border: Border.all(color: SahelColors.border),
                    borderRadius: BorderRadius.circular(SahelRadius.input),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: SahelSpacing.md),
                  child: InternationalPhoneNumberInput(
                    onInputChanged: (n) => _phoneNumber = n,
                    onInputValidated: (valid) => _phoneValid = valid,
                    selectorConfig: const SelectorConfig(
                      selectorType: PhoneInputSelectorType.BOTTOM_SHEET,
                      useBottomSheetSafeArea: true,
                    ),
                    initialValue: _phoneNumber,
                    textFieldController: _phoneCtrl,
                    formatInput: true,
                    keyboardType: TextInputType.phone,
                    inputDecoration: const InputDecoration(
                      labelText: 'Téléphone',
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                    ),
                  ),
                ),
                const SizedBox(height: SahelSpacing.md),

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
                    if (v == null || v.isEmpty) return 'Entrez un mot de passe';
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
                      child: Text(vm.errorMessage!,
                          style: SahelTextStyles.bodySmall
                              .copyWith(color: SahelColors.error)),
                    );
                  }
                  return const SizedBox.shrink();
                }),

                // Register button
                Consumer<AuthViewModel>(builder: (_, vm, __) {
                  return ElevatedButton(
                    onPressed: vm.isLoading ? null : _submit,
                    child: vm.isLoading
                        ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                                strokeWidth: 2.5, color: SahelColors.accent))
                        : const Text("S'inscrire"),
                  );
                }),
                const SizedBox(height: SahelSpacing.md),

                // Login link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Déjà un compte ?',
                        style: SahelTextStyles.bodyMedium
                            .copyWith(color: SahelColors.textSecondary)),
                    TextButton(
                      onPressed: () =>
                          Navigator.pushReplacementNamed(context, '/login'),
                      child: const Text('Se connecter',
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
