import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'theme/app_theme.dart';
import 'screens/auth/splash_screen.dart';
import 'screens/auth/welcome_screen.dart';
import 'screens/auth/phone_verification_screen.dart';
import 'screens/auth/otp_verification_screen.dart';
import 'screens/main/main_navigation.dart';
import 'screens/restaurant/restaurant_detail_screen.dart';
import 'screens/cart/cart_screen.dart';
import 'screens/cart/checkout_screen.dart';
import 'screens/order/order_tracking_screen.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode, // Only enable in debug mode
      builder: (context) => const RapidoApp(),
    ),
  );
}

class RapidoApp extends StatelessWidget {
  const RapidoApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rapido - Food Delivery',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(
              builder: (_) => const SplashScreen(),
            );
          case '/welcome':
            return MaterialPageRoute(
              builder: (_) => const WelcomeScreen(),
            );
          case '/phone-verification':
            return MaterialPageRoute(
              builder: (_) => const PhoneVerificationScreen(),
            );
          case '/otp-verification':
            return MaterialPageRoute(
              builder: (_) => OTPVerificationScreen(
                phoneNumber: settings.arguments as String? ?? '',
              ),
            );
          case '/main':
            return MaterialPageRoute(
              builder: (_) => const MainNavigation(),
            );
          case '/restaurant-detail':
            return MaterialPageRoute(
              builder: (_) => RestaurantDetailScreen(
                restaurant: settings.arguments as Map<String, dynamic>? ?? {},
              ),
            );
          case '/cart':
            return MaterialPageRoute(
              builder: (_) => const CartScreen(),
            );
          case '/checkout':
            return MaterialPageRoute(
              builder: (_) => const CheckoutScreen(),
            );
          case '/order-tracking':
            return MaterialPageRoute(
              builder: (_) => OrderTrackingScreen(
                orderData: settings.arguments as Map<String, dynamic>?,
              ),
            );
          default:
            return MaterialPageRoute(
              builder: (_) => const SplashScreen(),
            );
        }
      },
    );
  }
}
