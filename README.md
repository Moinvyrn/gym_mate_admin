# Gym Mate Admin

The staff app for **Gym Mate** (branded **Fitness Freaks**). Admins sign in to browse and search members, exercises and equipment, remove outdated exercises and equipment, and send push notifications to members. Members use the companion app, **[gym_mate](https://github.com/Moinvyrn/gym_mate)**. Both apps share one Firebase project.

![Flutter](.github/badges/flutter.svg)
![Dart](.github/badges/dart.svg)
![Firebase](.github/badges/firebase-firestore-auth-fcm.svg)
![Platform](.github/badges/platform-android-ios.svg)
![License](.github/badges/license-mit.svg)

![Gym Mate project cover](docs/media/cover.webp)

<img src="docs/media/demo.gif" alt="Admin home screen with the member list and a notification confirmation" width="260">

*The animation above is an illustration built from the app's source code, with sample data.*

*Gym Mate project cover. Member app screens and a demo are in the [gym_mate](https://github.com/Moinvyrn/gym_mate) README.*

## Features

- **Admin-only access**: sign-up creates accounts with the `Admin` role, and login rejects any account without it (member accounts belong in the member app). Forgot-password email and profile editing included.
- **Home** with Users, Gear and Fitness tabs showing members, equipment and exercises from Cloud Firestore.
- **Manage tab** with full lists of users, exercises and equipment, plus live search across all three (exercises by name, category or muscle group).
- **Exercise and equipment details** with delete (with a confirmation dialog), which removes the item from Firestore so it disappears from the member app.
- **Push notifications** to members through the FCM HTTP v1 API, from a notifications screen with preset fee and offer messages. In this version they go to one fixed test device token rather than to all members.
- Member *Delete* / *Deactivate* actions are in the UI but not wired to the backend yet.

## Tech stack

- Flutter and Dart, GetX for state, routing and DI
- Firebase Auth, Cloud Firestore, Firebase Storage, Firebase Cloud Messaging
- `googleapis_auth` (OAuth token for FCM HTTP v1), `http`, `flutter_local_notifications`, `cached_network_image`, `rxdart`, `iconsax`

## Project structure

```
lib/
├── main.dart                     # Firebase init, GetMaterialApp
├── models/                       # Exercise, equipment, user, notification models
├── repository/user_repository/   # UserController: load users, exercises, equipment; delete items
├── services/                     # Firestore services, FCM token + send, local notifications
├── view_models/controller/       # GetX controllers: login, signup, profile, password reset
├── view/
│   ├── auth/                     # Login, sign-up, forgot password, edit profile
│   └── dashboard/
│       ├── home/                 # Header, banner, tabs, notifications
│       ├── add/                  # Lists of users / exercises / equipment, search
│       ├── details_screens/      # Exercise and equipment details
│       └── settings/
└── res/                          # Theme, colors, routes, reusable widgets and lists
```

## Getting started

Requirements: Flutter SDK (Dart 3.5 or newer) and the same Firebase project as the member app, with Auth (email/password), Firestore and Cloud Messaging enabled.

```bash
git clone https://github.com/Moinvyrn/gym_mate_admin.git
cd gym_mate_admin
flutter pub get
flutter run
```

To use your own Firebase project, run `flutterfire configure` to regenerate `lib/firebase_options.dart` and `android/app/google-services.json`. Data lives in `users`, `Equipments` and `Workouts/{gym|cardio|boxing}/exercises`. Sending notifications (`lib/services/send_notification.dart`) needs service-account credentials for your project, and the project ID in the FCM URL. The credentials are never stored in the repo; pass them at build time:

```bash
flutter run --dart-define=SERVICE_ACCOUNT_JSON="$(cat service-account.json)"
```

## Team

Built in October 2024, mostly by Moin, with Sharjeel Awan contributing the notification handling.

## About

Gym Mate is by **Mueen Aly**, a mobile developer (Flutter, Swift, Kotlin) based in Islamabad, Pakistan, working remotely.

- Project page: [portfolio.mwien.com/projects/gym-mate](https://portfolio.mwien.com/projects/gym-mate)
- Portfolio: [portfolio.mwien.com](https://portfolio.mwien.com)
- GitHub: [@Moinvyrn](https://github.com/Moinvyrn)

Released under the [MIT License](LICENSE).
