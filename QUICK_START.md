# Quick Start Guide

## Prerequisites

Before you begin, ensure you have the following installed:

- **Flutter SDK** (version 3.7.0 or higher)
- **Dart SDK** (comes with Flutter)
- **Android Studio** or **VS Code** with Flutter extensions
- **Git** (for version control)

## Installation Steps

### 1. Clone or Copy the Project

```bash
# If using git
git clone <repository-url>
cd mobile_template

# Or simply copy the mobile_template folder to your desired location
```

### 2. Install Dependencies

```bash
flutter pub get
```

This will download all the required packages listed in `pubspec.yaml`.

### 3. Generate Code

The project uses code generation for JSON serialization. Run:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

This generates the `.g.dart` files needed for JSON serialization.

### 4. Verify Installation

Check that everything is set up correctly:

```bash
flutter doctor
```

Ensure all checkmarks are green, especially for:
- Flutter SDK
- Connected device or emulator
- Android toolchain (for Android development)
- Xcode (for iOS development on macOS)

### 5. Run the App

#### On an Emulator/Simulator

```bash
# List available devices
flutter devices

# Run on the default device
flutter run

# Run on a specific device
flutter run -d <device-id>
```

#### On a Physical Device

1. Enable Developer Mode on your device
2. Connect via USB
3. Run: `flutter run`

## Project Structure Overview

```
lib/
├── core/              # Shared functionality
├── features/          # Feature modules
│   ├── todo/         # Todo feature (full Clean Architecture)
│   ├── add_todo/     # Add todo feature
│   └── profile/      # Profile feature
└── main.dart         # App entry point
```

## Key Files to Know

| File | Purpose |
|------|---------|
| `lib/main.dart` | Application entry point |
| `lib/core/di/injection_container.dart` | Dependency injection setup |
| `lib/core/navigation/app_router.dart` | Navigation configuration |
| `lib/core/constants/api_constants.dart` | API endpoints and constants |
| `lib/core/theme/app_theme.dart` | Theme configuration |

## Making Your First Change

### Example: Change the App Theme Color

1. Open `lib/core/theme/app_theme.dart`
2. Find the `seedColor` property:
   ```dart
   colorScheme: ColorScheme.fromSeed(
     seedColor: Colors.blue,  // Change this
     brightness: Brightness.light,
   ),
   ```
3. Change `Colors.blue` to any color you want (e.g., `Colors.purple`)
4. Hot reload: Press `r` in the terminal or click the hot reload button

### Example: Add a New Todo Field

1. **Update Entity** (`lib/features/todo/domain/entities/todo_entity.dart`):
   ```dart
   class TodoEntity extends Equatable {
     final int id;
     final String todo;
     final bool completed;
     final int userId;
     final String? priority; // Add this
     
     // Update constructor and props
   }
   ```

2. **Update Model** (`lib/features/todo/data/models/todo_model.dart`):
   ```dart
   @JsonSerializable()
   class TodoModel extends TodoEntity {
     const TodoModel({
       required super.id,
       required super.todo,
       required super.completed,
       required super.userId,
       super.priority, // Add this
     });
   }
   ```

3. **Regenerate Code**:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Update UI** to display the new field

## Common Commands

### Development

```bash
# Run in debug mode
flutter run

# Run in profile mode (for performance testing)
flutter run --profile

# Run in release mode
flutter run --release

# Hot reload (while app is running)
# Press 'r' in terminal

# Hot restart (while app is running)
# Press 'R' in terminal
```

### Code Generation

```bash
# Generate code (JSON serialization)
flutter pub run build_runner build --delete-conflicting-outputs

# Watch for changes and auto-generate
flutter pub run build_runner watch --delete-conflicting-outputs
```

### Code Quality

```bash
# Analyze code for issues
flutter analyze

# Format code
flutter format lib/

# Run tests
flutter test
```

### Building

```bash
# Build Android APK (debug)
flutter build apk --debug

# Build Android APK (release)
flutter build apk --release

# Build Android App Bundle (for Play Store)
flutter build appbundle --release

# Build iOS (macOS only)
flutter build ios --release
```

## Adding a New Feature

Follow these steps to add a new feature using Clean Architecture:

### 1. Create Folder Structure

```bash
mkdir -p lib/features/my_feature/{data/{datasources,models,repositories},domain/{entities,repositories,usecases},presentation/{bloc,pages,widgets}}
```

### 2. Create Domain Layer

- Create entity in `domain/entities/`
- Create repository interface in `domain/repositories/`
- Create use cases in `domain/usecases/`

### 3. Create Data Layer

- Create model in `data/models/`
- Create data source in `data/datasources/`
- Implement repository in `data/repositories/`

### 4. Create Presentation Layer

- Create BLoC files in `presentation/bloc/`
- Create page in `presentation/pages/`
- Create widgets in `presentation/widgets/`

### 5. Register Dependencies

Add to `lib/core/di/injection_container.dart`:

```dart
// Data Sources
sl.registerLazySingleton<MyFeatureDataSource>(
  () => MyFeatureDataSourceImpl(apiClient: sl()),
);

// Repositories
sl.registerLazySingleton<MyFeatureRepository>(
  () => MyFeatureRepositoryImpl(dataSource: sl()),
);

// Use Cases
sl.registerLazySingleton(() => MyFeatureUseCase(sl()));

// BLoCs
sl.registerFactory(() => MyFeatureBloc(useCase: sl()));
```

### 6. Add Navigation

Add to `lib/core/navigation/app_router.dart`:

```dart
GoRoute(
  path: '/my-feature',
  pageBuilder: (context, state) => const NoTransitionPage(
    child: MyFeaturePage(),
  ),
),
```

## Troubleshooting

### Issue: "Gradle build failed"

**Solution**:
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter run
```

### Issue: "Code generation not working"

**Solution**:
```bash
flutter clean
flutter pub get
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

### Issue: "BLoC not updating UI"

**Check**:
1. Is the BLoC provided via `BlocProvider`?
2. Are you using `BlocBuilder` or `BlocConsumer`?
3. Are states properly extending `Equatable` with correct `props`?
4. Are you emitting new state instances (not mutating existing ones)?

### Issue: "API calls not working"

**Check**:
1. Is the device/emulator connected to the internet?
2. Check the API endpoint in `lib/core/constants/api_constants.dart`
3. Look at the logs for Dio interceptor output
4. Verify the API response format matches your models

## Testing the App

### Manual Testing Checklist

- [ ] App launches without errors
- [ ] Bottom navigation works (3 tabs)
- [ ] Todo list loads from API
- [ ] Pull-to-refresh works
- [ ] Add todo form validation works
- [ ] Add todo submits successfully
- [ ] Error states display correctly
- [ ] Retry button works after errors
- [ ] Profile page displays correctly
- [ ] Theme changes with system settings

### API Testing

The app uses DummyJSON API which is always available:

- **GET Todos**: https://dummyjson.com/todos?limit=3&skip=10
- **POST Todo**: https://dummyjson.com/todos/add

You can test these endpoints directly in your browser or with Postman.

## Next Steps

1. **Customize the App**
   - Change theme colors
   - Update app name in `pubspec.yaml`
   - Change app icon and splash screen

2. **Add Features**
   - Implement local storage (Hive/SQLite)
   - Add authentication
   - Implement search functionality
   - Add filters and sorting

3. **Improve Code**
   - Add unit tests
   - Add widget tests
   - Add integration tests
   - Implement error tracking

4. **Deploy**
   - Set up CI/CD pipeline
   - Configure app signing
   - Submit to app stores

## Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [BLoC Library](https://bloclibrary.dev/)
- [GoRouter Documentation](https://pub.dev/packages/go_router)
- [Dio Documentation](https://pub.dev/packages/dio)
- [GetIt Documentation](https://pub.dev/packages/get_it)

## Getting Help

If you encounter issues:

1. Check the documentation files:
   - `README.md` - Project overview
   - `FOLDER_STRUCTURE.md` - Architecture details
   - `ARCHITECTURE_DIAGRAM.md` - Visual diagrams
   - `IMPLEMENTATION_SUMMARY.md` - Implementation details

2. Run `flutter doctor` to check your setup

3. Check the logs for error messages

4. Review the BLoC state and events

## Summary

You now have a fully functional Flutter app with:
- ✅ Clean Architecture
- ✅ BLoC State Management
- ✅ API Integration
- ✅ Navigation
- ✅ Theming
- ✅ Error Handling

Start building your features on top of this solid foundation!

Happy coding! 🚀
