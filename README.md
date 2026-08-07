# Letmegrab Flutter Practical Assignment

Flutter application built for **Letmegrab E-Platform Private Limited** as part of the technical
assessment. The app is structured using Clean Architecture, Provider for state management, GetIt for
dependency injection, and GoRouter.

## Completed Tasks

### Task 1: Figma Animation

* Replicated the Figma prototype transition using `AnimatedBuilder`.

### Task 2: Dart Deduplication & Sorting Logic

* Implemented manual string parsing using ASCII character code units (`codeUnitAt`) to extract
  digits from input strings like `4 5,67 ,8, 1`.
* Filtered duplicates and sorted numbers in ascending order (`[1, 4, 5, 6, 7, 8]`) using a manual
  Bubble Sort loop.
* Built strictly without using `sort()`, `toSet()`, or regex utility methods.

### Task 3: TODO App

* **List Page:** View TODOs with live timers, status badges (`TODO`, `In-Progress`, `Done`), search
  bar, and delete action.
* **Add/Edit Form (BottomSheet):** Input fields with title validation, description, and duration (
  capped at 5 minutes).
* **Details Page:** Display timer countdown with Play, Pause, and Stop control buttons.
* **Storage & Notifications:** Local data encrypted with `flutter_secure_storage`. Triggers system
  notifications via `flutter_local_notifications` on TODO status changes.

## Folder Structure

```text
lib/
├── app/               # Main entry, root app setup, and GoRouter routes
├── core/              # Constants, GetIt service locator, notifications, toast utils
├── data/              # Data sources, models, and repository implementations
├── domain/            # Entities, abstract repository interfaces, and use cases
└── presentation/      # UI pages, reusable widgets, and Provider state management
```

## Dependencies Used

- `provider`: State management
- `get_it`: Service locator & dependency injection
- `go_router`: Navigation and routing
- `flutter_screenutil`: Responsive screen scaling
- `flutter_secure_storage`: Encrypted local data persistence
- `flutter_local_notifications`: Local system notifications
- `fluttertoast`: Toast feedback messages

## How to Run

1. Clone the repository:

```bash
git clone https://github.com/mahendra-tapaniya/letmegrab-flutter-app.git
cd letmegrab-flutter-app
```

2. Install dependencies:

```bash
flutter pub get
```

3. Run the application:

```bash
flutter run
```

## Development Environment

- Flutter SDK: `>=3.19.0`
- Dart SDK: `>=3.0.0 <4.0.0`
- Java JDK: 17
- Android Min SDK: 21

