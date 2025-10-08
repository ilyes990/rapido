import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/custom_button.dart';

class RestaurantDetailScreen extends StatefulWidget {
  final Map<String, dynamic> restaurant;

  const RestaurantDetailScreen({
    Key? key,
    required this.restaurant,
  }) : super(key: key);

  @override
  State<RestaurantDetailScreen> createState() => _RestaurantDetailScreenState();
}

class _RestaurantDetailScreenState extends State<RestaurantDetailScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();

  bool _isFavorite = false;
  int _cartItemCount = 0;
  double _cartTotal = 0.0;

  final List<String> _menuCategories = [
    'Appetizers',
    'Main Courses',
    'Desserts',
    'Beverages',
  ];

  final Map<String, List<Map<String, dynamic>>> _menuItems = {
    'Appetizers': [
      {
        'id': '1',
        'name': 'Garlic Bread',
        'description': 'Crispy bread with garlic butter and herbs',
        'price': 6.99,
        'image': 'assets/images/garlic_bread.jpg',
        'isVeg': true,
      },
      {
        'id': '2',
        'name': 'Buffalo Wings',
        'description': 'Spicy chicken wings with blue cheese dip',
        'price': 12.99,
        'image': 'assets/images/buffalo_wings.jpg',
        'isVeg': false,
      },
    ],
    'Main Courses': [
      {
        'id': '3',
        'name': 'Margherita Pizza',
        'description': 'Fresh tomatoes, mozzarella, and basil',
        'price': 18.99,
        'image': 'assets/images/margherita_pizza.jpg',
        'isVeg': true,
      },
      {
        'id': '4',
        'name': 'Pepperoni Pizza',
        'description': 'Classic pepperoni with mozzarella cheese',
        'price': 21.99,
        'image': 'assets/images/pepperoni_pizza.jpg',
        'isVeg': false,
      },
      {
        'id': '5',
        'name': 'Pasta Carbonara',
        'description': 'Creamy pasta with bacon and parmesan',
        'price': 16.99,
        'image': 'assets/images/pasta_carbonara.jpg',
        'isVeg': false,
      },
    ],
    'Desserts': [
      {
        'id': '6',
        'name': 'Tiramisu',
        'description': 'Classic Italian dessert with coffee',
        'price': 8.99,
        'image': 'assets/images/tiramisu.jpg',
        'isVeg': true,
      },
    ],
    'Beverages': [
      {
        'id': '7',
        'name': 'Coca Cola',
        'description': 'Refreshing cola drink',
        'price': 2.99,
        'image': 'assets/images/coca_cola.jpg',
        'isVeg': true,
      },
      {
        'id': '8',
        'name': 'Fresh Orange Juice',
        'description': 'Freshly squeezed orange juice',
        'price': 4.99,
        'image': 'assets/images/orange_juice.jpg',
        'isVeg': true,
      },
    ],
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _addToCart(Map<String, dynamic> item) {
    setState(() {
      _cartItemCount++;
      _cartTotal += item['price'];
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item['name']} added to cart'),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppBorderRadius.small),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // Restaurant Header
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            backgroundColor: AppColors.background,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  shape: BoxShape.circle,
                ),
                child:
                    const Icon(Icons.arrow_back, color: AppColors.textPrimary),
              ),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                    color:
                        _isFavorite ? AppColors.error : AppColors.textPrimary,
                  ),
                ),
                onPressed: () {
                  setState(() {
                    _isFavorite = !_isFavorite;
                  });
                },
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  color: AppColors.border.withOpacity(0.3),
                ),
                child: const Icon(
                  Icons.restaurant,
                  size: 80,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ),
          // Restaurant Info
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Restaurant Name and Rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.restaurant['name'] ?? 'Restaurant Name',
                          style: AppTextStyles.heading1,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: AppSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.success.withOpacity(0.1),
                          borderRadius:
                              BorderRadius.circular(AppBorderRadius.small),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star,
                              size: 16,
                              color: AppColors.warning,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Text(
                              '${widget.restaurant['rating'] ?? 4.5}',
                              style: AppTextStyles.bodyMedium.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  // Reviews Count
                  Text(
                    '120 reviews',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  // Delivery Info
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 16,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        '${widget.restaurant['deliveryTime'] ?? '25-30'} min',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Icon(
                        Icons.location_on,
                        size: 16,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        widget.restaurant['distance'] ?? '0.8 km away',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Icon(
                        Icons.delivery_dining,
                        size: 16,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        '\$${widget.restaurant['deliveryFee'] ?? 2.50} delivery',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  // Tabs
                  TabBar(
                    controller: _tabController,
                    indicatorColor: AppColors.primary,
                    labelColor: AppColors.primary,
                    unselectedLabelColor: AppColors.textSecondary,
                    labelStyle: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    unselectedLabelStyle: AppTextStyles.bodyMedium,
                    tabs: const [
                      Tab(text: 'Menu'),
                      Tab(text: 'Info'),
                      Tab(text: 'Reviews'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Tab Content
          SliverFillRemaining(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildMenuTab(),
                _buildInfoTab(),
                _buildReviewsTab(),
              ],
            ),
          ),
        ],
      ),
      // Bottom Cart Bar
      bottomNavigationBar: _cartItemCount > 0 ? _buildCartBar() : null,
    );
  }

  Widget _buildMenuTab() {
    return CustomScrollView(
      slivers: [
        // Menu Categories
        SliverAppBar(
          pinned: true,
          backgroundColor: AppColors.background,
          automaticallyImplyLeading: false,
          toolbarHeight: 60,
          flexibleSpace: Container(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              itemCount: _menuCategories.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(right: AppSpacing.sm),
                  child: FilterChip(
                    label: Text(_menuCategories[index]),
                    onSelected: (selected) {
                      // Handle category selection
                    },
                    backgroundColor: AppColors.background,
                    side: const BorderSide(color: AppColors.border),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    labelStyle: AppTextStyles.bodySmall,
                  ),
                );
              },
            ),
          ),
        ),
        // Menu Items
        ...List.generate(_menuCategories.length, (categoryIndex) {
          final category = _menuCategories[categoryIndex];
          final items = _menuItems[category] ?? [];

          return SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Text(
                  category,
                  style: AppTextStyles.heading3,
                ),
              ),
              ...List.generate(items.length, (itemIndex) {
                final item = items[itemIndex];
                return _buildMenuItem(item);
              }),
            ]),
          );
        }),
      ],
    );
  }

  Widget _buildMenuItem(Map<String, dynamic> item) {
    return CustomCard(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Item Image
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.border.withOpacity(0.3),
              borderRadius: BorderRadius.circular(AppBorderRadius.small),
            ),
            child: const Icon(
              Icons.fastfood,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          // Item Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      item['isVeg'] ? Icons.circle : Icons.change_history,
                      size: 12,
                      color:
                          item['isVeg'] ? AppColors.success : AppColors.error,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Expanded(
                      child: Text(
                        item['name'],
                        style: AppTextStyles.bodyLarge.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  item['description'],
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${item['price'].toStringAsFixed(2)}',
                      style: AppTextStyles.bodyLarge.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                    SizedBox(
                      width: 80,
                      height: 32,
                      child: ElevatedButton(
                        onPressed: () => _addToCart(item),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(AppBorderRadius.small),
                          ),
                        ),
                        child: const Icon(
                          Icons.add,
                          size: 16,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About',
            style: AppTextStyles.heading3,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Authentic Italian cuisine served with love. Our chefs use only the finest ingredients to create dishes that transport you straight to Italy.',
            style: AppTextStyles.bodyLarge.copyWith(
              height: 1.5,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Opening Hours',
            style: AppTextStyles.heading3,
          ),
          const SizedBox(height: AppSpacing.md),
          _buildInfoRow('Monday - Friday', '11:00 AM - 10:00 PM'),
          _buildInfoRow('Saturday', '10:00 AM - 11:00 PM'),
          _buildInfoRow('Sunday', '10:00 AM - 9:00 PM'),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Contact',
            style: AppTextStyles.heading3,
          ),
          const SizedBox(height: AppSpacing.md),
          _buildInfoRow('Phone', '+1 (555) 123-4567'),
          _buildInfoRow('Address', '123 Main Street, Downtown'),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: AppTextStyles.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildReviewsTab() {
    final reviews = [
      {
        'name': 'Sarah Johnson',
        'rating': 5,
        'comment': 'Amazing food and fast delivery! The pizza was perfect.',
        'date': '2 days ago',
      },
      {
        'name': 'Mike Chen',
        'rating': 4,
        'comment': 'Good quality food, will order again.',
        'date': '1 week ago',
      },
      {
        'name': 'Emma Wilson',
        'rating': 5,
        'comment': 'Best Italian restaurant in town!',
        'date': '2 weeks ago',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: reviews.length,
      itemBuilder: (context, index) {
        final review = reviews[index];
        return CustomCard(
          margin: const EdgeInsets.only(bottom: AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    review['name'] as String,
                    style: AppTextStyles.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    review['date'] as String,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Row(
                children: List.generate(5, (starIndex) {
                  return Icon(
                    starIndex < (review['rating'] as int)
                        ? Icons.star
                        : Icons.star_border,
                    size: 16,
                    color: AppColors.warning,
                  );
                }),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                review['comment'] as String,
                style: AppTextStyles.bodyMedium,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCartBar() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.background,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppBorderRadius.small),
              ),
              child: Text(
                '$_cartItemCount items',
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: CustomButton(
                text: 'View Cart • \$${_cartTotal.toStringAsFixed(2)}',
                onPressed: () {
                  Navigator.pushNamed(context, '/cart');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
