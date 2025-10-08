import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Profile'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // Navigate to settings
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            children: [
              // Profile Header
              CustomCard(
                child: Column(
                  children: [
                    // Avatar
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: AppColors.primary.withOpacity(0.1),
                      child: const Icon(
                        Icons.person,
                        size: 50,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    // User Info
                    Text(
                      'John Doe',
                      style: AppTextStyles.heading2,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'john.doe@email.com',
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      '+1 (555) 123-4567',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    // Edit Profile Button
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          // Navigate to edit profile
                        },
                        child: const Text('Edit Profile'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Quick Stats
              Row(
                children: [
                  Expanded(
                    child: CustomCard(
                      child: Column(
                        children: [
                          Text(
                            '24',
                            style: AppTextStyles.heading2.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'Total Orders',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: CustomCard(
                      child: Column(
                        children: [
                          Text(
                            '\$248',
                            style: AppTextStyles.heading2.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'Total Spent',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              // Menu Options
              CustomCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _buildMenuTile(
                      icon: Icons.receipt_long,
                      title: 'Order History',
                      onTap: () {
                        // Navigate to order history
                      },
                    ),
                    _buildDivider(),
                    _buildMenuTile(
                      icon: Icons.location_on,
                      title: 'Saved Addresses',
                      onTap: () {
                        // Navigate to addresses
                      },
                    ),
                    _buildDivider(),
                    _buildMenuTile(
                      icon: Icons.payment,
                      title: 'Payment Methods',
                      onTap: () {
                        // Navigate to payment methods
                      },
                    ),
                    _buildDivider(),
                    _buildMenuTile(
                      icon: Icons.local_offer,
                      title: 'Coupons & Offers',
                      onTap: () {
                        // Navigate to offers
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Support & Settings
              CustomCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _buildMenuTile(
                      icon: Icons.help_outline,
                      title: 'Help & Support',
                      onTap: () {
                        // Navigate to support
                      },
                    ),
                    _buildDivider(),
                    _buildMenuTile(
                      icon: Icons.star_outline,
                      title: 'Rate the App',
                      onTap: () {
                        // Show rating dialog
                      },
                    ),
                    _buildDivider(),
                    _buildMenuTile(
                      icon: Icons.share,
                      title: 'Share with Friends',
                      onTap: () {
                        // Share app
                      },
                    ),
                    _buildDivider(),
                    _buildMenuTile(
                      icon: Icons.privacy_tip_outlined,
                      title: 'Privacy Policy',
                      onTap: () {
                        // Show privacy policy
                      },
                    ),
                    _buildDivider(),
                    _buildMenuTile(
                      icon: Icons.description_outlined,
                      title: 'Terms of Service',
                      onTap: () {
                        // Show terms
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // Logout
              CustomCard(
                padding: EdgeInsets.zero,
                child: _buildMenuTile(
                  icon: Icons.logout,
                  title: 'Logout',
                  textColor: AppColors.error,
                  onTap: () {
                    _showLogoutDialog(context);
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              // App Version
              Text(
                'Rapido v1.0.0',
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? textColor,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: textColor ?? AppColors.textPrimary,
      ),
      title: Text(
        title,
        style: AppTextStyles.bodyLarge.copyWith(
          color: textColor ?? AppColors.textPrimary,
        ),
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: AppColors.textSecondary,
      ),
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return const Divider(
      height: 1,
      color: AppColors.border,
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            'Logout',
            style: AppTextStyles.heading3,
          ),
          content: Text(
            'Are you sure you want to logout?',
            style: AppTextStyles.bodyLarge,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                // Perform logout
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/welcome',
                  (route) => false,
                );
              },
              child: Text(
                'Logout',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.error,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

