import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/custom_button.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({Key? key}) : super(key: key);

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _instructionsController = TextEditingController();
  bool _isLoading = false;

  final Map<String, dynamic> _selectedAddress = {
    'id': '1',
    'label': 'Home',
    'address': '123 Main Street, Apt 4B',
    'city': 'Downtown, NY 10001',
    'isDefault': true,
  };

  final Map<String, dynamic> _selectedPayment = {
    'id': '1',
    'type': 'card',
    'label': 'Credit Card',
    'details': '•••• •••• •••• 1234',
    'brand': 'Visa',
    'isDefault': true,
  };

  final Map<String, dynamic> _orderSummary = {
    'subtotal': 44.97,
    'deliveryFee': 2.50,
    'tax': 3.60,
    'total': 51.07,
  };

  @override
  void dispose() {
    _instructionsController.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 3));

    setState(() {
      _isLoading = false;
    });

    if (mounted) {
      // Navigate to order tracking
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/order-tracking',
        (route) => route.settings.name == '/main',
        arguments: {
          'orderId': 'ORD${DateTime.now().millisecondsSinceEpoch}',
          'total': _orderSummary['total'],
        },
      );
    }
  }

  void _showAddressSelector() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppBorderRadius.large),
        ),
      ),
      builder: (context) => _buildAddressSelector(),
    );
  }

  void _showPaymentSelector() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppBorderRadius.large),
        ),
      ),
      builder: (context) => _buildPaymentSelector(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Checkout'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Delivery Address
            Text(
              'Delivery Address',
              style: AppTextStyles.heading3,
            ),
            const SizedBox(height: AppSpacing.md),
            CustomCard(
              onTap: _showAddressSelector,
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius:
                          BorderRadius.circular(AppBorderRadius.small),
                    ),
                    child: const Icon(
                      Icons.location_on,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              _selectedAddress['label'],
                              style: AppTextStyles.bodyLarge.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (_selectedAddress['isDefault'])
                              Container(
                                margin:
                                    const EdgeInsets.only(left: AppSpacing.sm),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.sm,
                                  vertical: AppSpacing.xs,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.success.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(
                                      AppBorderRadius.small),
                                ),
                                child: Text(
                                  'Default',
                                  style: AppTextStyles.caption.copyWith(
                                    color: AppColors.success,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          _selectedAddress['address'],
                          style: AppTextStyles.bodyMedium,
                        ),
                        Text(
                          _selectedAddress['city'],
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right,
                    color: AppColors.textSecondary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Payment Method
            Text(
              'Payment Method',
              style: AppTextStyles.heading3,
            ),
            const SizedBox(height: AppSpacing.md),
            CustomCard(
              onTap: _showPaymentSelector,
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius:
                          BorderRadius.circular(AppBorderRadius.small),
                    ),
                    child: const Icon(
                      Icons.payment,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              _selectedPayment['label'],
                              style: AppTextStyles.bodyLarge.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (_selectedPayment['isDefault'])
                              Container(
                                margin:
                                    const EdgeInsets.only(left: AppSpacing.sm),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.sm,
                                  vertical: AppSpacing.xs,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.success.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(
                                      AppBorderRadius.small),
                                ),
                                child: Text(
                                  'Default',
                                  style: AppTextStyles.caption.copyWith(
                                    color: AppColors.success,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          _selectedPayment['details'],
                          style: AppTextStyles.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right,
                    color: AppColors.textSecondary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Delivery Instructions
            Text(
              'Delivery Instructions (Optional)',
              style: AppTextStyles.heading3,
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _instructionsController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Add any special instructions for the delivery...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Order Summary
            CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.receipt_long,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        'Order Summary',
                        style: AppTextStyles.heading3,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _buildSummaryRow('Subtotal', _orderSummary['subtotal']),
                  _buildSummaryRow(
                      'Delivery Fee', _orderSummary['deliveryFee']),
                  _buildSummaryRow('Tax', _orderSummary['tax']),
                  const Divider(color: AppColors.border),
                  _buildSummaryRow('Total', _orderSummary['total'],
                      isTotal: true),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Place Order Button
            CustomButton(
              text: _isLoading
                  ? 'Placing Order...'
                  : 'Place Order • \$${_orderSummary['total'].toStringAsFixed(2)}',
              onPressed: _isLoading ? null : _placeOrder,
              isLoading: _isLoading,
            ),
            const SizedBox(height: AppSpacing.md),

            // Terms
            Text(
              'By placing this order, you agree to our Terms of Service and Privacy Policy',
              style: AppTextStyles.caption.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, double amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isTotal
                ? AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600)
                : AppTextStyles.bodyMedium
                    .copyWith(color: AppColors.textSecondary),
          ),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: isTotal
                ? AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  )
                : AppTextStyles.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildAddressSelector() {
    final addresses = [
      {
        'id': '1',
        'label': 'Home',
        'address': '123 Main Street, Apt 4B',
        'city': 'Downtown, NY 10001',
        'isDefault': true,
      },
      {
        'id': '2',
        'label': 'Work',
        'address': '456 Business Ave, Suite 200',
        'city': 'Business District, NY 10002',
        'isDefault': false,
      },
    ];

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Select Address',
            style: AppTextStyles.heading3,
          ),
          const SizedBox(height: AppSpacing.md),
          ...List.generate(addresses.length, (index) {
            final address = addresses[index];
            return CustomCard(
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              onTap: () {
                setState(() {
                  // Update selected address logic here
                });
                Navigator.pop(context);
              },
              child: Row(
                children: [
                  Radio<String>(
                    value: address['id'] as String,
                    groupValue: _selectedAddress['id'] as String,
                    onChanged: (value) {
                      // Handle selection
                    },
                    activeColor: AppColors.primary,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          address['label'] as String,
                          style: AppTextStyles.bodyLarge.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          address['address'] as String,
                          style: AppTextStyles.bodyMedium,
                        ),
                        Text(
                          address['city'] as String,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: AppSpacing.md),
          CustomButton(
            text: 'Add New Address',
            isSecondary: true,
            onPressed: () {
              Navigator.pop(context);
              // Navigate to add address screen
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentSelector() {
    final paymentMethods = [
      {
        'id': '1',
        'type': 'card',
        'label': 'Credit Card',
        'details': '•••• •••• •••• 1234',
        'brand': 'Visa',
        'isDefault': true,
      },
      {
        'id': '2',
        'type': 'card',
        'label': 'Debit Card',
        'details': '•••• •••• •••• 5678',
        'brand': 'Mastercard',
        'isDefault': false,
      },
      {
        'id': '3',
        'type': 'wallet',
        'label': 'Apple Pay',
        'details': 'Touch ID or Face ID',
        'brand': 'Apple',
        'isDefault': false,
      },
    ];

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Select Payment Method',
            style: AppTextStyles.heading3,
          ),
          const SizedBox(height: AppSpacing.md),
          ...List.generate(paymentMethods.length, (index) {
            final payment = paymentMethods[index];
            return CustomCard(
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              onTap: () {
                setState(() {
                  // Update selected payment logic here
                });
                Navigator.pop(context);
              },
              child: Row(
                children: [
                  Radio<String>(
                    value: payment['id'] as String,
                    groupValue: _selectedPayment['id'] as String,
                    onChanged: (value) {
                      // Handle selection
                    },
                    activeColor: AppColors.primary,
                  ),
                  Icon(
                    payment['type'] == 'card'
                        ? Icons.credit_card
                        : Icons.account_balance_wallet,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          payment['label'] as String,
                          style: AppTextStyles.bodyLarge.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          payment['details'] as String,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: AppSpacing.md),
          CustomButton(
            text: 'Add New Payment Method',
            isSecondary: true,
            onPressed: () {
              Navigator.pop(context);
              // Navigate to add payment method screen
            },
          ),
        ],
      ),
    );
  }
}
