// lib/views/auth/splash_view.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_theme.dart';
import '../../core/dev_config.dart'; // ← dev mode flag
import '../../viewmodels/auth_viewmodel.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fadeAnim;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200));
    _fadeAnim = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeIn));
    _scaleAnim = Tween<double>(begin: 0.7, end: 1)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut));
    _ctrl.forward();

    // Attempt session restore, then navigate
    _initApp();
  }

  Future<void> _initApp() async {
    await Future.delayed(const Duration(milliseconds: 1800));
    if (!mounted) return;

    // ── DEV MODE: skip session restore, always go to /login ──
    if (kDevMode) {
      Navigator.pushReplacementNamed(context, '/login');
      return;
    }
    // ── PROD MODE: restore session and route accordingly ────
    final authVM = context.read<AuthViewModel>();
    await authVM.tryRestoreSession();

    if (!mounted) return;

    if (authVM.isLoggedIn && authVM.role != null) {
      if (authVM.isCustomer && !authVM.customerHasLocation) {
        Navigator.pushReplacementNamed(context, '/location-setup');
      } else if (authVM.isCustomer) {
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        Navigator.pushReplacementNamed(context, '/home');
      }
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SahelColors.primary,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnim,
          child: ScaleTransition(
            scale: _scaleAnim,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: SahelColors.accent,
                    borderRadius: BorderRadius.circular(SahelRadius.card),
                  ),
                  child: const Icon(Icons.storefront_rounded,
                      color: SahelColors.primary, size: 56),
                ),
                const SizedBox(height: SahelSpacing.lg),
                Text(
                  'Sahel',
                  style: SahelTextStyles.displayLarge.copyWith(
                    color: SahelColors.accent,
                    fontSize: 40,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: SahelSpacing.sm),
                Text(
                  'Street Food • Livraison',
                  style: SahelTextStyles.label
                      .copyWith(color: SahelColors.accent.withAlpha(180)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
