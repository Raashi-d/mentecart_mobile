# MenteCart Mobile

Flutter mobile app for MenteCart service booking platform.

## Tech Stack
- Flutter 3.35.4 / Dart 3.9.2
- BLoC state management (flutter_bloc)
- Dio for HTTP
- SharedPreferences for JWT storage

## Prerequisites
- Flutter SDK 3.x+
- Android device or emulator
- Backend running (see backend README)

## Setup & Run

1. Clone the repo
2. Install dependencies:
```bash
   flutter pub get
```
3. Create `.env` file in project root:
API_BASE_URL=http://your_pc_ip:3000
Replace `your_pc_ip` with your machine's local IP address.
   For physical device testing, make sure phone and PC are on same WiFi.

4. Run the app:
```bash
   flutter run
```

## App Structure
lib/
├── core/
│   ├── api/         → Dio client + interceptors + exceptions
│   └── storage/     → JWT token storage
├── features/
│   ├── auth/        → Login, Signup (BLoC)
│   ├── services/    → Browse catalogue, Service detail (BLoC)
│   ├── cart/        → Cart management (BLoC)
│   └── bookings/    → Checkout, My Bookings (BLoC)
└── main.dart

## Features
- Email + password authentication
- Browse service catalogue with search and category filter
- Service detail with available time slots
- Slot availability indicators (available/selected/full)
- Cart with 15 minute slot hold
- Checkout with order summary
- My Bookings with cancel functionality
- Logout

## State Management
Every feature follows the same BLoC pattern:
- **Events** — things that happen (user taps button)
- **States** — what UI shows (loading/success/error)
- **BLoC** — receives events, calls repository, emits states
- **Repository** — handles all API calls
- No setState used for business logic

## Known Limitations
- No refresh token flow — app redirects to login on token expiry
- No push notifications for booking updates
- User profile screen not implemented
- Images loaded from URL (Unsplash) — requires internet