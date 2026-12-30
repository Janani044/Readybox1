# ReadyBox — Be Prepared, Stay Safe.

ReadyBox is a responsive Flutter emergency preparedness application designed to help households organize emergency kits, follow disaster and first aid guides, manage family plans, track essential documents, and stay informed with alerts.

## Features

- **Authentication & Onboarding:** Animated Splash Screen, 3-page Onboarding flow, Login, Registration (with confirm password validation), and Forgot Password via Firebase Authentication.
- **Home Dashboard:** Welcome header, preparedness progress tracker, Quick Actions grid, Emergency Shortcuts, and bottom navigation (`Home`, `Kits`, `Alerts`, `Guide`).
- **Emergency Kits & Checklist:** 7 kit categories (`Food`, `Water`, `First Aid`, `Documents`, `Communication`, `Clothing`, `Hygiene`), interactive checklist with quantity controls, packed status, Add/Edit/Delete CRUD dialogs, and Firestore persistence.
- **Progress Tracker:** Automatic overall and category-wise completion breakdown.
- **Disaster Guides & First Aid:** Detailed Before/During/After instructions, Precautions, Do's and Don'ts for 7 disasters (`Floods`, `Earthquakes`, `Cyclones`, `Fires`, `Landslides`, `Thunderstorms`, `Heatwaves`), plus 7 educational First Aid guides (`Burns`, `Cuts`, `Bleeding`, `Sprains`, `Fainting`, `Dehydration`, `CPR Awareness`).
- **Emergency Contacts & Family Preparedness:** Quick cards for `112`, `108`, `101`, and `100`, personal contacts management, family members, meeting points, and communication plans stored securely in Firestore.
- **Document Manager:** Categorized records with masked sensitive reference numbers, expiry badges, and reminder toggles.
- **Alerts & Notifications:** Severity-filtered emergency alerts (clearly labeled demonstration data), plus local notification reminders for kit reviews, pending supplies, and document expiry.
- **Global Search, Profile & Settings:** Instant search across items, guides, first aid, and contacts; editable user profile with emergency medical info and logout; persisted Light/Dark mode and notification preferences.
- **Offline Storage & Sync:** Local JSON persistence via `shared_preferences` with retryable cloud sync (`SyncService`).

## Firebase Configuration

1. Run `flutterfire configure` inside `Common-Template/Source-Code/` to replace placeholder values in `lib/firebase_options.dart`.
2. Enable **Email/Password Authentication** and **Cloud Firestore** in the Firebase Console.
3. Apply appropriate Firestore security rules so each user can only access `users/{uid}/**`.

## Android Permissions

Configured in `Common-Template/Source-Code/android/app/src/main/AndroidManifest.xml`:
- `android.permission.INTERNET`
- `android.permission.ACCESS_NETWORK_STATE`

## Testing & Build

```bash
cd Common-Template/Source-Code
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

## Status

- `flutter analyze`: **0 issues**
- `flutter test`: **50/50 tests passing**
