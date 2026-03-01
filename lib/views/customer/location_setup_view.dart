// lib/views/customer/location_setup_view.dart
// ─────────────────────────────────────────────────────────────
//  Mandatory GPS setup for new customers.
//
//  DEV MODE  (kDevMode = true):
//    → Shows a mock map UI (no Google Maps SDK loaded).
//      Tapping "Confirmer" just navigates to /home.
//
//  PROD MODE (kDevMode = false):
//    → Full-screen GoogleMap with draggable center pin,
//      auto-locate via Geolocator, and real coordinate capture.
// ─────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_theme.dart';
import '../../core/dev_config.dart';
import '../../viewmodels/customer_viewmodel.dart';

// Only import Google Maps in PROD — but since Dart doesn't support
// conditional imports at runtime, we guard usage with kDevMode checks.
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationSetupView extends StatefulWidget {
  const LocationSetupView({super.key});

  @override
  State<LocationSetupView> createState() => _LocationSetupViewState();
}

class _LocationSetupViewState extends State<LocationSetupView> {
  GoogleMapController? _mapController;

  @override
  void initState() {
    super.initState();
    if (!kDevMode) {
      // Only attempt GPS auto-locate in prod mode
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<CustomerViewModel>().autoLocate();
      });
    }
  }

  void _onCameraMove(CameraPosition pos) {
    context.read<CustomerViewModel>().updateStagedPin(
          pos.target.latitude,
          pos.target.longitude,
        );
  }

  void _confirm() {
    if (!kDevMode) {
      context.read<CustomerViewModel>().confirmLocation();
    }
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    // ── DEV MODE: mock map UI ──────────────────────────────────
    if (kDevMode) {
      return Scaffold(
        backgroundColor: SahelColors.background,
        body: Stack(
          children: [
            // Mock map background
            _MockMapBackground(),

            // Central pin
            const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.location_pin,
                      color: SahelColors.primary, size: 52),
                  SizedBox(height: 32),
                ],
              ),
            ),

            // Top bar
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(SahelSpacing.md),
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: SahelColors.background,
                          borderRadius: BorderRadius.circular(SahelRadius.card),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(30),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: SahelSpacing.md,
                              vertical: SahelSpacing.sm),
                          child: Row(
                            children: [
                              Icon(Icons.developer_mode_rounded,
                                  color: SahelColors.warning, size: 16),
                              SizedBox(width: SahelSpacing.xs),
                              Text('Dev Mode — Carte simulée',
                                  style: SahelTextStyles.heading3),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom panel
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(SahelSpacing.lg,
                    SahelSpacing.lg, SahelSpacing.lg, SahelSpacing.xl),
                decoration: const BoxDecoration(
                  color: SahelColors.background,
                  borderRadius: BorderRadius.vertical(
                      top: Radius.circular(SahelRadius.card)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(SahelSpacing.md),
                      decoration: BoxDecoration(
                        color: SahelColors.warning.withAlpha(20),
                        borderRadius: BorderRadius.circular(SahelRadius.input),
                        border: Border.all(
                            color: SahelColors.warning.withAlpha(80)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.info_outline_rounded,
                              color: SahelColors.warning, size: 18),
                          const SizedBox(width: SahelSpacing.sm),
                          Expanded(
                            child: Text(
                              'Dev Mode actif — coordonnées fictives.\n'
                              'Ajoutez une vraie clé API Maps pour la prod.',
                              style: SahelTextStyles.bodySmall
                                  .copyWith(color: SahelColors.warning),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: SahelSpacing.md),
                    // Fake coordinates pill
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined,
                            color: SahelColors.primary, size: 20),
                        const SizedBox(width: SahelSpacing.sm),
                        Text(
                          '36.73770, 3.08610  (Alger — simulé)',
                          style: SahelTextStyles.bodyMedium
                              .copyWith(color: SahelColors.textSecondary),
                        ),
                      ],
                    ),
                    const SizedBox(height: SahelSpacing.md),
                    ElevatedButton(
                      onPressed: _confirm,
                      child: const Text('Confirmer ma position →'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    // ── PROD MODE: real Google Map ─────────────────────────────
    return Consumer<CustomerViewModel>(builder: (_, vm, __) {
      final initialPos = CameraPosition(
        target: LatLng(vm.stagedLat, vm.stagedLng),
        zoom: 15,
      );

      return Scaffold(
        backgroundColor: SahelColors.background,
        body: Stack(
          children: [
            // Real map
            GoogleMap(
              initialCameraPosition: initialPos,
              onMapCreated: (c) => _mapController = c,
              onCameraMove: _onCameraMove,
              myLocationEnabled: true,
              myLocationButtonEnabled: false,
              zoomControlsEnabled: false,
            ),

            // Central pin
            const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.location_pin,
                      color: SahelColors.primary, size: 52),
                  SizedBox(height: 32),
                ],
              ),
            ),

            // Top bar
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(SahelSpacing.md),
                  child: Container(
                    decoration: BoxDecoration(
                      color: SahelColors.background,
                      borderRadius: BorderRadius.circular(SahelRadius.card),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(30),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: SahelSpacing.md,
                          vertical: SahelSpacing.sm),
                      child: Text('Choisissez votre adresse',
                          style: SahelTextStyles.heading3),
                    ),
                  ),
                ),
              ),
            ),

            // Bottom panel
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(SahelSpacing.lg,
                    SahelSpacing.lg, SahelSpacing.lg, SahelSpacing.xl),
                decoration: const BoxDecoration(
                  color: SahelColors.background,
                  borderRadius: BorderRadius.vertical(
                      top: Radius.circular(SahelRadius.card)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined,
                            color: SahelColors.primary, size: 20),
                        const SizedBox(width: SahelSpacing.sm),
                        Expanded(
                          child: Text(
                            '${vm.stagedLat.toStringAsFixed(5)}, '
                            '${vm.stagedLng.toStringAsFixed(5)}',
                            style: SahelTextStyles.bodyMedium
                                .copyWith(color: SahelColors.textSecondary),
                          ),
                        ),
                        // Auto-locate button
                        IconButton(
                          icon: vm.isLocating
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: SahelColors.primary))
                              : const Icon(Icons.my_location_rounded,
                                  color: SahelColors.primary),
                          onPressed: vm.isLocating ? null : vm.autoLocate,
                        ),
                      ],
                    ),
                    if (vm.locationError != null) ...[
                      const SizedBox(height: SahelSpacing.sm),
                      Text(vm.locationError!,
                          style: SahelTextStyles.bodySmall
                              .copyWith(color: SahelColors.error)),
                    ],
                    const SizedBox(height: SahelSpacing.md),
                    ElevatedButton(
                      onPressed: _confirm,
                      child: const Text('Confirmer ma position'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}

// ── Mock map background widget ───────────────────────────────
class _MockMapBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFE8E0D5), // OSM-like beige
      child: CustomPaint(
        painter: _MockMapPainter(),
        child: Container(),
      ),
    );
  }
}

class _MockMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 18
      ..strokeCap = StrokeCap.round;

    final roadPaintSm = Paint()
      ..color = Colors.white.withAlpha(180)
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;

    final blockPaint = Paint()..color = const Color(0xFFD5C9B8);

    // Draw some fake city blocks
    final blocks = [
      Rect.fromLTWH(20, 80, 120, 90),
      Rect.fromLTWH(160, 60, 100, 80),
      Rect.fromLTWH(280, 90, 130, 70),
      Rect.fromLTWH(20, 200, 90, 100),
      Rect.fromLTWH(130, 190, 140, 85),
      Rect.fromLTWH(290, 180, 110, 95),
      Rect.fromLTWH(30, 330, 115, 80),
      Rect.fromLTWH(165, 320, 100, 90),
      Rect.fromLTWH(285, 310, 130, 85),
      Rect.fromLTWH(10, 450, 90, 100),
      Rect.fromLTWH(120, 440, 150, 90),
      Rect.fromLTWH(290, 460, 120, 80),
      Rect.fromLTWH(20, 580, 110, 85),
      Rect.fromLTWH(150, 570, 130, 90),
      Rect.fromLTWH(300, 560, 100, 95),
    ];

    for (final b in blocks) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(b, const Radius.circular(4)),
        blockPaint,
      );
    }

    // Draw horizontal roads
    for (double y = 175; y < size.height; y += 135) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), roadPaint);
    }
    // Draw vertical roads
    for (double x = 145; x < size.width; x += 145) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), roadPaint);
    }

    // Smaller side streets
    for (double y = 100; y < size.height; y += 135) {
      canvas.drawLine(Offset(20, y), Offset(size.width - 20, y), roadPaintSm);
    }

    // Green park blob
    final parkPaint = Paint()..color = const Color(0xFFC8DDB0);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height / 2 - 30),
        width: 80,
        height: 50,
      ),
      parkPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
