// lib/views/auth/role_selection_view.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_theme.dart';
import '../../core/dev_config.dart'; // ← dev mode flag
import '../../services/auth_service.dart';
import '../../viewmodels/auth_viewmodel.dart';

class RoleSelectionView extends StatelessWidget {
  const RoleSelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SahelColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(SahelSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(flex: 1),
              // Icon
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: SahelColors.primary,
                  borderRadius: BorderRadius.circular(SahelRadius.card),
                ),
                child: const Icon(Icons.people_alt_outlined,
                    color: SahelColors.accent, size: 34),
              ),
              const SizedBox(height: SahelSpacing.xl),
              Text('Qui êtes-vous ?', style: SahelTextStyles.displayMedium),
              const SizedBox(height: SahelSpacing.sm),
              Text(
                'Choisissez votre rôle pour continuer.',
                style: SahelTextStyles.bodyLarge
                    .copyWith(color: SahelColors.textSecondary),
              ),
              const Spacer(flex: 2),

              // Customer card
              _RoleCard(
                title: 'Client',
                subtitle: 'Commandez votre street food préféré',
                icon: Icons.shopping_bag_outlined,
                role: UserRole.customer,
                onTap: (vm) async {
                  // ── DEV MODE ─────────────────────────────
                  if (kDevMode) {
                    if (!context.mounted) return;
                    Navigator.pushReplacementNamed(context, '/location-setup');
                    return;
                  }
                  // ── PROD MODE ───────────────────────────
                  await vm.selectRole(UserRole.customer);
                  if (!context.mounted) return;
                  if (vm.customerHasLocation) {
                    Navigator.pushReplacementNamed(context, '/home');
                  } else {
                    Navigator.pushReplacementNamed(context, '/location-setup');
                  }
                },
              ),
              const SizedBox(height: SahelSpacing.md),

              // Livreur card
              _RoleCard(
                title: 'Livreur',
                subtitle: 'Acceptez et livrez des commandes',
                icon: Icons.delivery_dining_rounded,
                role: UserRole.livreur,
                onTap: (vm) async {
                  // ── DEV MODE ──────────────────────────
                  if (kDevMode) {
                    if (!context.mounted) return;
                    Navigator.pushReplacementNamed(context, '/home');
                    return;
                  }
                  // ── PROD MODE ─────────────────────────
                  await vm.selectRole(UserRole.livreur);
                  if (!context.mounted) return;
                  Navigator.pushReplacementNamed(context, '/home');
                },
              ),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final UserRole role;
  final void Function(AuthViewModel vm) onTap;

  const _RoleCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.role,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthViewModel>(builder: (_, vm, __) {
      final selected = vm.role == role;
      return GestureDetector(
        onTap: vm.isLoading ? null : () => onTap(vm),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          padding: const EdgeInsets.all(SahelSpacing.lg),
          decoration: BoxDecoration(
            color: selected ? SahelColors.primaryLight : SahelColors.surfaceVar,
            border: Border.all(
              color: selected ? SahelColors.primary : SahelColors.border,
              width: selected ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(SahelRadius.card),
          ),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: selected ? SahelColors.primary : SahelColors.border,
                  borderRadius: BorderRadius.circular(SahelRadius.input),
                ),
                child: Icon(icon,
                    color: selected
                        ? SahelColors.accent
                        : SahelColors.textSecondary,
                    size: 28),
              ),
              const SizedBox(width: SahelSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: SahelTextStyles.heading2),
                    const SizedBox(height: SahelSpacing.xs),
                    Text(subtitle,
                        style: SahelTextStyles.bodySmall
                            .copyWith(color: SahelColors.textSecondary)),
                  ],
                ),
              ),
              if (vm.isLoading && selected)
                const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                      strokeWidth: 2.5, color: SahelColors.accent),
                )
              else
                Icon(
                  selected
                      ? Icons.check_circle_rounded
                      : Icons.chevron_right_rounded,
                  color: selected
                      ? SahelColors.primary
                      : SahelColors.textSecondary,
                ),
            ],
          ),
        ),
      );
    });
  }
}
