# READYBOX — Be Prepared, Stay Safe.

## Application Name

**ReadyBox**

ReadyBox is a responsive Flutter emergency preparedness application designed to help individuals and households organize emergency kits, follow disaster safety and first aid guides, manage family plans, protect essential documents, and stay informed with timely alerts.

---

## Application ID

- **Android Application ID:** `com.example.rainwater_calculator`
- **Package Name:** `rainwater_calculator`
- **Version:** `1.0.0+1`
- **Source Location:** `Common-Template/Source-Code/`

> **Note:** Before publishing to Google Play, update `applicationId` in `Common-Template/Source-Code/android/app/build.gradle.kts` to a unique production identifier (e.g., `com.readybox.app`).

---

## Application Features

- **Splash Screen & Onboarding:** Animated ReadyBox splash screen with tagline *"Be Prepared, Stay Safe."*, auth-aware startup routing, and a 3-page onboarding flow (`Skip`, `Next`, `Get Started`).
- **Authentication (Firebase):** Responsive Login screen with show/hide password toggle, Registration with confirm password validation, Forgot Password email reset, and clear Firebase error handling.
- **Home Dashboard:** Welcome banner, preparedness progress indicator, Quick Actions grid, Emergency Shortcuts, and bottom navigation (`Home`, `Kits`, `Alerts`, `Guide`).
- **Emergency Kit Categories:** 7 visually distinct category cards (`Food`, `Water`, `First Aid`, `Documents`, `Communication`, `Clothing`, `Hygiene`) with per-category progress tracking.
- **Interactive Emergency Checklist:** Checkboxes, quantity `+/-` controls, packed/pending status, live progress bar, and full Add/Edit/Delete CRUD dialogs with confirmation prompts.
- **Progress Tracker:** Automatic calculation of completed items, pending items, overall percentage, and category-wise readiness.
- **Disaster Guides & Safety Instructions:** Detailed **Before**, **During**, **After**, **Precautions**, **Do's**, and **Don'ts** for 7 scenarios (`Floods`, `Earthquakes`, `Cyclones`, `Fires`, `Landslides`, `Thunderstorms`, `Heatwaves`).
- **First Aid Guide:** Step-by-step educational guides with safety warnings for `Burns`, `Cuts`, `Bleeding`, `Sprains`, `Fainting`, `Dehydration`, and `CPR Awareness`.
- **Emergency Contacts:** Quick-dial cards for official helplines (`112`, `108`, `101`, `100`) plus personal emergency contact management.
- **Family Preparedness:** Manage family members, meeting points, out-of-area contacts, and household communication plans with Cloud Firestore persistence.
- **Document Manager:** Categorized records with masked sensitive reference numbers (show/hide toggle), expiry badges, and reminder switches.
- **Emergency Alerts & Notifications:** Severity-filtered alerts with timestamps and clearly labeled demonstration data, plus local notification reminders for kit reviews, pending supplies, and document expiry.
- **Global Search:** Instant search across emergency kit items, disaster guides, first aid topics, and contacts with direct navigation.
- **User Profile & Settings:** Editable personal and medical emergency details with logout, persisted Light/Dark theme mode, notification preferences, Privacy Policy, and About ReadyBox.
- **Offline Storage & Sync:** Reliable JSON persistence via `shared_preferences` with retryable cloud synchronization.

---

## End Users

- **Households & Families:** Parents and family members organizing 72-hour emergency kits, meeting points, and communication plans.
- **Students & Solo Residents:** Individuals living in hostels, dorms, or apartments who need quick access to emergency contacts (`112`, `108`, `101`, `100`), first aid steps, and supply checklists.
- **Travelers & Commuters:** People who want portable, offline-ready disaster safety guidance and protected document references.
- **Community Volunteers & First Responders:** Local volunteers who reference disaster protocols and promote household preparedness.

---

## Technical Flow

ReadyBox follows a clean, offline-first layered architecture. User actions originate in the Flutter UI, flow through the state/provider layer (`AppProvider`), update in-memory application models and services, persist reliably in local storage (`SharedPreferences`), and synchronize with Cloud Firestore when online.

```mermaid
flowchart TD
    UI["Flutter UI Layer<br/>(Screens & Widgets)"]
    Provider["AppProvider<br/>(State Management & Actions)"]
    AppData["Application Data Layer<br/>(Models & Services: Checklist, FamilyPlan, Profile, Guides, Alerts)"]
    Local["Local Storage<br/>(SharedPreferences / OfflineStorageService)"]
    Cloud["Firebase Backend<br/>(Firebase Auth & Cloud Firestore via SyncService)"]

    UI -->|"User interactions & events"| Provider
    Provider -->|"Reactive state updates"| UI
    Provider -->|"Read / update records"| AppData
    AppData -->|"Validated data & progress"| Provider
    AppData -->|"Save JSON & pending sync flag"| Local
    Local -->|"Restore cached data offline"| AppData
    AppData -.->|"Sync when online / retry on failure"| Cloud
    Cloud -.->|"Auth state & remote snapshots"| AppData
```

### Flow Summary

1. **UI Layer:** Screens (Dashboard, Checklist, Guides, Alerts, Profile, Settings) render state and capture user actions.
2. **AppProvider:** Coordinates UI state, triggers validation, updates readiness metrics, and notifies listeners on change.
3. **Application Data:** Domain models (`ChecklistItem`, `KitCategory`, `DisasterGuide`, `FirstAidGuide`, `EmergencyContact`, `FamilyPlan`, `DocumentRecord`, `EmergencyAlert`, `UserProfile`) and services manage business logic and serialization.
4. **Local Storage:** `OfflineStorageService` and `SettingsService` persist checklist data, pending sync flags, and user preferences locally so the app remains reliable offline.
5. **Cloud Sync:** `SyncService`, `AuthService`, and Firestore services synchronize essential data with Firebase whenever network connectivity is available, retaining pending changes on failure.

---

## Build & Test

```bash
cd Common-Template/Source-Code
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```
