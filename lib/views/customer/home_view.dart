// lib/views/customer/home_view.dart
// ─────────────────────────────────────────────────────────────
//  Customer Home — minimalist category list with SliverAppBar
// ─────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/app_theme.dart';
import '../../models/plat_model.dart';
import '../../viewmodels/auth_viewmodel.dart';
import '../../viewmodels/home_viewmodel.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeViewModel>().loadCategories();
    });
  }

  /// Launch phone dialer
  Future<void> _callSupport() async {
    final uri = Uri(scheme: 'tel', path: '+213555000000');
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    final authVM = context.watch<AuthViewModel>();
    final homeVM = context.watch<HomeViewModel>();
    final customer = authVM.customer;

    return Scaffold(
      backgroundColor: SahelColors.background,
      body: CustomScrollView(
        slivers: [
          // ── SliverAppBar — Sahel Yellow ─────────────────────
          SliverAppBar(
            backgroundColor: SahelColors.primary,
            foregroundColor: SahelColors.accent,
            floating: false,
            pinned: true,
            expandedHeight: 160,
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.pin,
              background: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                      SahelSpacing.lg, SahelSpacing.md,
                      SahelSpacing.lg, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Bonjour, ${customer?.nom.split(' ').first ?? 'Ami'} 👋',
                                  style: SahelTextStyles.heading2.copyWith(
                                      color: SahelColors.accent),
                                ),
                                const SizedBox(height: SahelSpacing.xs),
                                // Location pill
                                GestureDetector(
                                  onTap: () => Navigator.pushNamed(
                                      context, '/location-setup'),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.location_on_rounded,
                                          color: SahelColors.accent, size: 16),
                                      const SizedBox(width: 4),
                                      Text(
                                        customer?.location != null
                                            ? 'Ma position  ▾'
                                            : 'Définir ma position',
                                        style: SahelTextStyles.label.copyWith(
                                            color: SahelColors.accent
                                                .withAlpha(200)),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Avatar / Logout
                          PopupMenuButton<String>(
                            child: CircleAvatar(
                              backgroundColor: SahelColors.accent,
                              radius: 22,
                              child: Text(
                                (customer?.nom.isNotEmpty == true)
                                    ? customer!.nom[0].toUpperCase()
                                    : 'S',
                                style: SahelTextStyles.heading2.copyWith(
                                    color: SahelColors.primary),
                              ),
                            ),
                            onSelected: (v) {
                              if (v == 'logout') authVM.logout().then((_) {
                                if (context.mounted) {
                                  Navigator.pushReplacementNamed(
                                      context, '/login');
                                }
                              });
                            },
                            itemBuilder: (_) => [
                              const PopupMenuItem(
                                value: 'logout',
                                child: Text('Se déconnecter'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Search bar in bottom of collapsed area
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(52),
              child: Container(
                color: SahelColors.primary,
                padding: const EdgeInsets.fromLTRB(
                    SahelSpacing.lg, 0, SahelSpacing.lg, SahelSpacing.md),
                child: Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: SahelColors.background,
                    borderRadius: BorderRadius.circular(SahelRadius.button),
                  ),
                  child: TextField(
                    readOnly: true,
                    decoration: InputDecoration(
                      hintText: 'Rechercher un plat…',
                      hintStyle: SahelTextStyles.bodyMedium
                          .copyWith(color: SahelColors.textHint),
                      prefixIcon: const Icon(Icons.search_rounded,
                          color: SahelColors.textHint),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding:
                          const EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ── Section title ────────────────────────────────────
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                  SahelSpacing.lg, SahelSpacing.lg,
                  SahelSpacing.lg, SahelSpacing.sm),
              child: Text('Que souhaitez-vous ?',
                  style: SahelTextStyles.heading1),
            ),
          ),

          // ── Category list ────────────────────────────────────
          if (homeVM.isLoading)
            const SliverFillRemaining(
              child: Center(
                child: CircularProgressIndicator(color: SahelColors.primary),
              ),
            )
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final cat = homeVM.categories[index];
                  return _CategoryTile(
                    category: cat,
                    isSelected: homeVM.selectedCategorie?.id == cat.id,
                    onTap: () => homeVM.selectCategorie(cat),
                  );
                },
                childCount: homeVM.categories.length,
              ),
            ),

          // ── Bottom padding ───────────────────────────────────
          const SliverToBoxAdapter(
            child: SizedBox(height: SahelSpacing.xxl),
          ),
        ],
      ),

      // ── FAB: call support ────────────────────────────────────
      floatingActionButton: FloatingActionButton(
        onPressed: _callSupport,
        backgroundColor: SahelColors.accent,
        child: const Icon(Icons.support_agent_rounded,
            color: SahelColors.primary),
      ),
    );
  }
}

// ── Category List Tile ───────────────────────────────────────
class _CategoryTile extends StatelessWidget {
  final CategorieModel category;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryTile({
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      margin: const EdgeInsets.symmetric(
          horizontal: SahelSpacing.lg, vertical: SahelSpacing.xs),
      decoration: BoxDecoration(
        color: isSelected ? SahelColors.primaryLight : SahelColors.surfaceVar,
        border: Border.all(
          color: isSelected ? SahelColors.primary : SahelColors.border,
          width: isSelected ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(SahelRadius.card),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
            horizontal: SahelSpacing.lg,
            vertical: SahelSpacing.sm),
        leading: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: isSelected ? SahelColors.primary : SahelColors.border,
            borderRadius: BorderRadius.circular(SahelRadius.input),
          ),
          child: Center(
            child: Text(
              category.emoji ?? '🍽️',
              style: const TextStyle(fontSize: 26),
            ),
          ),
        ),
        title: Text(category.nom, style: SahelTextStyles.heading3),
        trailing: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: isSelected ? SahelColors.primary : SahelColors.background,
            border: Border.all(
              color: isSelected ? SahelColors.primary : SahelColors.border,
            ),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.chevron_right_rounded,
            color: isSelected ? SahelColors.accent : SahelColors.textSecondary,
            size: 20,
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}
