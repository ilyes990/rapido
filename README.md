# Rapido - Food Delivery App

A modern and beautiful food delivery app built with Flutter, following Material Design principles and featuring a clean, intuitive user interface.

## Features

### Customer App
- **Authentication Flow**: Phone verification with OTP
- **Restaurant Discovery**: Browse restaurants with filters and search
- **Menu & Ordering**: Detailed restaurant menus with cart management
- **Order Tracking**: Real-time order status and delivery tracking
- **User Profile**: Order history, saved addresses, payment methods

### Core Screens
1. **Splash Screen**: Animated app introduction
2. **Welcome Screen**: Onboarding with social login options
3. **Phone & OTP Verification**: Secure authentication flow
4. **Home Screen**: Restaurant listings with search and filters
5. **Restaurant Detail**: Menu browsing with categories and add to cart
6. **Cart & Checkout**: Order summary and payment flow
7. **Order Tracking**: Live delivery tracking with driver info
8. **Profile**: User management and app settings

## Design System

### Colors
- **Primary**: #FFD700 (Yellow)
- **Background**: #FFFFFF (White)
- **Text Primary**: #1A1A1A
- **Text Secondary**: #6C6C6C
- **Success**: #2ECC71
- **Error**: #E74C3C

### Typography
- **Heading 1**: 28px, Bold
- **Heading 2**: 24px, Semibold
- **Heading 3**: 20px, Semibold
- **Body Large**: 16px, Regular
- **Body Medium**: 14px, Regular

### Spacing
- **XS**: 4px
- **SM**: 8px
- **MD**: 16px
- **LG**: 24px
- **XL**: 32px

## Project Structure

```
lib/
├── main.dart                 # App entry point with routing
├── theme/
│   └── app_theme.dart       # Design system & theme configuration
├── widgets/
│   ├── custom_button.dart   # Reusable button component
│   └── custom_card.dart     # Reusable card component
├── screens/
│   ├── auth/               # Authentication screens
│   │   ├── splash_screen.dart
│   │   ├── welcome_screen.dart
│   │   ├── phone_verification_screen.dart
│   │   └── otp_verification_screen.dart
│   ├── main/               # Main app screens
│   │   ├── main_navigation.dart
│   │   ├── home_screen.dart
│   │   ├── search_screen.dart
│   │   ├── orders_screen.dart
│   │   └── profile_screen.dart
│   ├── restaurant/         # Restaurant related screens
│   │   └── restaurant_detail_screen.dart
│   ├── cart/              # Cart and checkout
│   │   ├── cart_screen.dart
│   │   └── checkout_screen.dart
│   └── order/             # Order management
│       └── order_tracking_screen.dart
```

## Getting Started

### Prerequisites
- Flutter SDK (3.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Android emulator or iOS simulator

### Installation

1. Clone the repository:
```bash
git clone https://github.com/your-username/rapido.git
cd rapido
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Key Features Implementation

### Navigation Flow
- **Splash → Welcome → Phone Verification → OTP → Main App**
- **Bottom Navigation**: Home, Search, Orders, Profile
- **Deep Linking**: Direct navigation to restaurant details, order tracking

### State Management
- Built with StatefulWidget for local state
- Form validation with TextFormField
- Cart state management across screens

### UI/UX Highlights
- **Consistent Design System**: Unified colors, typography, and spacing
- **Smooth Animations**: Page transitions and loading states
- **Responsive Design**: Adapts to different screen sizes
- **Accessibility**: Semantic labels and proper contrast ratios

### Mock Data
The app includes realistic mock data for:
- Restaurant listings with ratings and delivery info
- Menu items with categories and pricing
- Order history and tracking states
- User profile information

## Future Enhancements

- **Real API Integration**: Connect to backend services
- **Payment Gateway**: Stripe/PayPal integration
- **Push Notifications**: Order status updates
- **Location Services**: GPS tracking and address detection
- **Social Features**: Reviews, ratings, and sharing
- **Multi-language Support**: Internationalization

## Development Notes

- **Clean Architecture**: Separation of concerns with organized folder structure
- **Reusable Components**: Custom widgets for consistency
- **Type Safety**: Proper type annotations and null safety
- **Performance**: Efficient list rendering with ListView.builder
- **Error Handling**: Graceful error states and user feedback

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.