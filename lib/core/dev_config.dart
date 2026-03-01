// lib/core/dev_config.dart
// ─────────────────────────────────────────────────────────────
//  DEV MODE SWITCH
//  ┌─────────────────────────────────────────────────────────┐
//  │  Set kDevMode = true  → bypass API, jump page-to-page   │
//  │  Set kDevMode = false → full real API flow              │
//  └─────────────────────────────────────────────────────────┘
//
//  When you have the backend ready:
//    1. Open this file
//    2. Change the line below to:  const bool kDevMode = false;
//    3. Hot-restart the app  →  done!
// ─────────────────────────────────────────────────────────────

const bool kDevMode = true; // ← FLIP THIS when backend is ready
