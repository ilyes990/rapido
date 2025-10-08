import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_card.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({Key? key}) : super(key: key);

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _activeOrders = [
    {
      'id': 'ORD001',
      'restaurant': 'Pizza Palace',
      'items': ['Margherita Pizza', 'Garlic Bread'],
      'total': 24.50,
      'status': 'preparing',
      'estimatedTime': 15,
      'orderTime': DateTime.now().subtract(const Duration(minutes: 10)),
    },
    {
      'id': 'ORD002',
      'restaurant': 'Burger Barn',
      'items': ['Classic Burger', 'Fries'],
      'total': 18.99,
      'status': 'on_the_way',
      'estimatedTime': 8,
      'orderTime': DateTime.now().subtract(const Duration(minutes: 25)),
    },
  ];

  final List<Map<String, dynamic>> _pastOrders = [
    {
      'id': 'ORD003',
      'restaurant': 'Healthy Bites',
      'items': ['Caesar Salad', 'Green Smoothie'],
      'total': 16.75,
      'status': 'delivered',
      'orderTime': DateTime.now().subtract(const Duration(days: 1)),
      'rating': 5,
    },
    {
      'id': 'ORD004',
      'restaurant': 'Taco Fiesta',
      'items': ['Chicken Tacos x3', 'Guacamole'],
      'total': 22.30,
      'status': 'delivered',
      'orderTime': DateTime.now().subtract(const Duration(days: 3)),
      'rating': 4,
    },
    {
      'id': 'ORD005',
      'restaurant': 'Pizza Palace',
      'items': ['Pepperoni Pizza', 'Coke'],
      'total': 19.99,
      'status': 'delivered',
      'orderTime': DateTime.now().subtract(const Duration(days: 7)),
      'rating': null,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'preparing':
        return 'Preparing your order';
      case 'on_the_way':
        return 'On the way';
      case 'delivered':
        return 'Delivered';
      default:
        return 'Unknown';
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'preparing':
        return AppColors.warning;
      case 'on_the_way':
        return AppColors.primary;
      case 'delivered':
        return AppColors.success;
      default:
        return AppColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Orders'),
        automaticallyImplyLeading: false,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.primary,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
          labelStyle: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: AppTextStyles.bodyMedium,
          tabs: const [
            Tab(text: 'Active'),
            Tab(text: 'Past Orders'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildActiveOrders(),
          _buildPastOrders(),
        ],
      ),
    );
  }

  Widget _buildActiveOrders() {
    if (_activeOrders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_long_outlined,
              size: 80,
              color: AppColors.textSecondary.withOpacity(0.5),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'No active orders',
              style: AppTextStyles.heading3.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Your current orders will appear here',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: _activeOrders.length,
      itemBuilder: (context, index) {
        final order = _activeOrders[index];
        return _buildActiveOrderCard(order);
      },
    );
  }

  Widget _buildActiveOrderCard(Map<String, dynamic> order) {
    return CustomCard(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      onTap: () {
        Navigator.pushNamed(
          context,
          '/order-tracking',
          arguments: order,
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Order Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                order['restaurant'],
                style: AppTextStyles.heading3,
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: _getStatusColor(order['status']).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppBorderRadius.small),
                ),
                child: Text(
                  _getStatusText(order['status']),
                  style: AppTextStyles.caption.copyWith(
                    color: _getStatusColor(order['status']),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          // Order ID and Time
          Row(
            children: [
              Text(
                'Order #${order['id']}',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Text(
                '${order['orderTime'].hour.toString().padLeft(2, '0')}:${order['orderTime'].minute.toString().padLeft(2, '0')}',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          // Items
          ...List.generate(order['items'].length, (index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: Text(
                '• ${order['items'][index]}',
                style: AppTextStyles.bodyMedium,
              ),
            );
          }),
          const SizedBox(height: AppSpacing.md),
          // Total and ETA
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total: \$${order['total'].toStringAsFixed(2)}',
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (order['estimatedTime'] != null)
                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 16,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      '${order['estimatedTime']} min',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPastOrders() {
    if (_pastOrders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.history,
              size: 80,
              color: AppColors.textSecondary.withOpacity(0.5),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'No past orders',
              style: AppTextStyles.heading3.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Your order history will appear here',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: _pastOrders.length,
      itemBuilder: (context, index) {
        final order = _pastOrders[index];
        return _buildPastOrderCard(order);
      },
    );
  }

  Widget _buildPastOrderCard(Map<String, dynamic> order) {
    return CustomCard(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      onTap: () {
        // Show order details
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Order Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                order['restaurant'],
                style: AppTextStyles.heading3,
              ),
              Text(
                '${order['orderTime'].day}/${order['orderTime'].month}/${order['orderTime'].year}',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          // Order ID
          Text(
            'Order #${order['id']}',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          // Items
          Text(
            order['items'].join(', '),
            style: AppTextStyles.bodyMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.md),
          // Total and Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total: \$${order['total'].toStringAsFixed(2)}',
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Row(
                children: [
                  if (order['rating'] == null)
                    TextButton(
                      onPressed: () {
                        // Show rating dialog
                      },
                      child: Text(
                        'Rate',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    )
                  else
                    Row(
                      children: [
                        ...List.generate(5, (index) {
                          return Icon(
                            index < order['rating']
                                ? Icons.star
                                : Icons.star_border,
                            size: 16,
                            color: AppColors.warning,
                          );
                        }),
                      ],
                    ),
                  const SizedBox(width: AppSpacing.sm),
                  TextButton(
                    onPressed: () {
                      // Reorder
                    },
                    child: Text(
                      'Reorder',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

