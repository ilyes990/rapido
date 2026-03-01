// lib/main.dart
// ─────────────────────────────────────────────────────────────
//  Sahel — Street Food Delivery App
//  Entry point: wires providers, routes, and theme
// ─────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/app_theme.dart';
import 'viewmodels/auth_viewmodel.dart';
import 'viewmodels/customer_viewmodel.dart';
import 'viewmodels/home_viewmodel.dart';
import 'views/auth/splash_view.dart';
import 'views/auth/login_view.dart';
import 'views/auth/register_view.dart';
import 'views/auth/role_selection_view.dart';
import 'views/customer/location_setup_view.dart';
import 'views/customer/home_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SahelApp());
}

class SahelApp extends StatelessWidget {
  const SahelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Auth — top-level provider
        ChangeNotifierProvider<AuthViewModel>(
          create: (_) => AuthViewModel(),
        ),
        // Customer GPS — depends on AuthViewModel
        ChangeNotifierProxyProvider<AuthViewModel, CustomerViewModel>(
          create: (ctx) => CustomerViewModel(ctx.read<AuthViewModel>()),
          update: (ctx, auth, prev) => prev ?? CustomerViewModel(auth),
        ),
        // Home — independent
        ChangeNotifierProvider<HomeViewModel>(
          create: (_) => HomeViewModel(),
        ),
      ],
      child: MaterialApp(
        title: 'Sahel',
        debugShowCheckedModeBanner: false,
        theme: SahelTheme.light,
        initialRoute: '/',
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/':
              return _route(const SplashView());
            case '/login':
              return _route(const LoginView());
            case '/register':
              return _route(const RegisterView());
            case '/role-selection':
              return _route(const RoleSelectionView());
            case '/location-setup':
              return _route(const LocationSetupView());
            case '/home':
              return _route(const HomeView());
            default:
              return _route(const SplashView());
          }
        },
      ),
    );
  }

  MaterialPageRoute<void> _route(Widget page) =>
      MaterialPageRoute(builder: (_) => page);
}
