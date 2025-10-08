# Device Preview Setup Guide

## Overview
Device Preview is now enabled in your Rapido app! This allows you to test your app on different device sizes and orientations without needing physical devices.

## What's Been Added

### 1. Dependencies
- Added `device_preview: ^1.1.0` to pubspec.yaml
- Added logo asset: `asset/logo.jpg`

### 2. Main App Configuration
- Device Preview wrapper in main.dart
- Only enabled in debug mode (disabled in release builds)
- Proper locale and media query inheritance

### 3. Logo Integration
- Logo image is now used in the splash screen
- Fallback to icon if image fails to load
- Proper sizing and styling with border radius

## How to Use Device Preview

### 1. Running the App
```bash
flutter run
```
The Device Preview panel will automatically appear on the right side of your app.

### 2. Device Preview Features
- **Device Selection**: Choose from various iPhone, Android, and tablet models
- **Orientation**: Switch between portrait and landscape
- **Accessibility**: Test with different font sizes and accessibility features
- **Safe Area**: See how your app looks with different notches and home indicators
- **Keyboard**: Test keyboard interactions
- **Screenshots**: Take screenshots of your app on different devices

### 3. Available Devices
- iPhone models (iPhone 13, iPhone SE, etc.)
- Android phones (Pixel, Samsung Galaxy, etc.)
- Tablets (iPad, Android tablets)
- Custom device frames

### 4. Testing Your App
1. **Responsive Design**: Check how your UI adapts to different screen sizes
2. **Safe Areas**: Ensure content doesn't get cut off by notches
3. **Orientation**: Test both portrait and landscape modes
4. **Accessibility**: Test with larger fonts and accessibility features

## Logo Implementation

### Asset Configuration
```yaml
flutter:
  assets:
    - asset/logo.jpg
```

### Splash Screen Logo
The logo is implemented with:
- Proper error handling (fallback to icon)
- Rounded corners matching the design system
- Shadow effects for visual depth
- Responsive sizing (120x120)

### Usage in Code
```dart
Image.asset(
  'asset/logo.jpg',
  width: 120,
  height: 120,
  fit: BoxFit.cover,
  errorBuilder: (context, error, stackTrace) {
    // Fallback implementation
  },
)
```

## Benefits

### 1. Development Efficiency
- No need for multiple physical devices
- Quick testing across different screen sizes
- Easy orientation testing

### 2. Design Validation
- Ensure consistent UI across devices
- Test edge cases (small screens, large screens)
- Validate responsive design decisions

### 3. Client Presentations
- Showcase app on different devices
- Demonstrate responsive behavior
- Professional presentation tool

## Tips for Best Results

### 1. Test Common Devices
Focus on popular devices like:
- iPhone 13/14 (iOS)
- Google Pixel (Android)
- iPad (tablet experience)

### 2. Check Key Screens
Prioritize testing:
- Splash screen (logo visibility)
- Home screen (restaurant cards layout)
- Restaurant detail (scrolling content)
- Cart and checkout (form layouts)

### 3. Accessibility Testing
- Test with larger font sizes
- Check color contrast
- Ensure touch targets are adequate

## Performance Notes
- Device Preview only runs in debug mode
- Automatically disabled in release builds
- No impact on production performance
- Safe to keep enabled during development

Your Rapido app is now ready for comprehensive device testing! 🚀

