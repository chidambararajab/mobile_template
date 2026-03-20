# Flutter Todo App - Clean Architecture Template

A production-ready Flutter application template using Clean Architecture, BLoC pattern, and best practices. This project serves as a reusable base template for future Flutter applications.

## Features

- ✅ Clean Architecture (Presentation, Domain, Data layers)
- ✅ BLoC State Management (flutter_bloc)
- ✅ Dependency Injection (get_it)
- ✅ API Integration with Dio
- ✅ Navigation with GoRouter
- ✅ Light/Dark Theme Support
- ✅ Logging and Interceptors
- ✅ JSON Serialization
- ✅ SOLID Principles
- ✅ Error Handling
- ✅ Reusable Components

## Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   └── api_constants.dart          # API endpoints and constants
│   ├── di/
│   │   └── injection_container.dart    # Dependency injection setup
│   ├── error/
│   │   ├── exceptions.dart             # Custom exceptions
│   │   └── failures.dart               # Failure classes
│   ├── navigation/
│   │   ├── app_router.dart             # GoRouter configuration
│   │   └── bottom_nav_scaffold.dart    # Bottom navigation wrapper
│   ├── network/
│   │   └── api_client.dart             # Dio API client with interceptors
│   └── theme/
│       └── app_theme.dart              # Light/Dark theme configuration
│
├── features/
│   ├── todo/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── todo_remote_datasource.dart
│   │   │   ├── models/
│   │   │   │   ├── todo_model.dart
│   │   │   │   ├── todo_model.g.dart
│   │   │   │   ├── todo_response_model.dart
│   │   │   │   └── todo_response_model.g.dart
│   │   │   └── repositories/
│   │   │       └── todo_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── todo_entity.dart
│   │   │   ├── repositories/
│   │   │   │   └── todo_repository.dart
│   │   │   └── usecases/
│   │   │       ├── add_todo_usecase.dart
│   │   │       └── get_todos_usecase.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── todo_bloc.dart
│   │       │   ├── todo_event.dart
│   │       │   └── todo_state.dart
│   │       ├── pages/
│   │       │   └── todo_list_page.dart
│   │       └── widgets/
│   │           └── todo_item_widget.dart
│   │
│   ├── add_todo/
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── add_todo_bloc.dart
│   │       │   ├── add_todo_event.dart
│   │       │   └── add_todo_state.dart
│   │       └── pages/
│   │           └── add_todo_page.dart
│   │
│   └── profile/
│       └── presentation/
│           └── pages/
│               └── profile_page.dart
│
└── main.dart                           # App entry point
```

## Architecture Layers

### 1. Presentation Layer
- **BLoC**: Business Logic Components for state management
- **Pages**: Screen widgets
- **Widgets**: Reusable UI components

### 2. Domain Layer
- **Entities**: Business objects
- **Repositories**: Abstract repository interfaces
- **Use Cases**: Business logic operations

### 3. Data Layer
- **Data Sources**: Remote/Local data sources
- **Models**: Data models with JSON serialization
- **Repositories**: Repository implementations

## Getting Started

### Prerequisites

- Flutter SDK (^3.7.0)
- Dart SDK
- An IDE (VS Code, Android Studio, or IntelliJ)

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd mobile_template
```

2. Install dependencies:
```bash
flutter pub get
```

3. Generate JSON serialization code:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. Run the app:
```bash
flutter run
```

## Dependencies

### Production Dependencies
- `flutter_bloc: ^8.1.3` - State management
- `equatable: ^2.0.5` - Value equality
- `get_it: ^7.6.4` - Dependency injection
- `dio: ^5.4.0` - HTTP client
- `dartz: ^0.10.1` - Functional programming
- `json_annotation: ^4.8.1` - JSON serialization annotations
- `go_router: ^13.0.0` - Navigation
- `logger: ^2.0.2+1` - Logging

### Development Dependencies
- `build_runner: ^2.4.6` - Code generation
- `json_serializable: ^6.7.1` - JSON serialization
- `flutter_lints: ^5.0.0` - Linting rules

## API Integration

The app uses the DummyJSON API for demonstration:

- **GET Todos**: `https://dummyjson.com/todos?limit=3&skip=10`
- **POST Todo**: `https://dummyjson.com/todos/add`

## Features Overview

### Todo List Screen
- Fetches todos from API
- Displays list with loading and error states
- Pull-to-refresh functionality
- Error handling with retry option

### Add Todo Screen
- Form to create a new todo
- Form validation
- POST request integration
- Success/error feedback

### Profile Screen
- Static mock UI with user information
- Settings and preferences sections
- Ready for future implementation

## Navigation

The app uses GoRouter with a bottom navigation bar containing 3 tabs:
1. **Todos** - View all todos
2. **Add Todo** - Create new todo
3. **Profile** - User profile

## State Management

The app uses BLoC pattern with the following states:
- **Initial**: Initial state
- **Loading**: Data is being fetched
- **Loaded/Success**: Data successfully loaded
- **Error**: An error occurred

## Error Handling

Comprehensive error handling with:
- Custom exceptions (ServerException, NetworkException)
- Failure classes (ServerFailure, NetworkFailure)
- User-friendly error messages
- Retry mechanisms

## Theming

The app supports both light and dark themes:
- Material 3 design
- System theme detection
- Consistent color scheme
- Custom card and input styles

## Code Quality

- Follows SOLID principles
- Clean Architecture pattern
- Null safety enabled
- Type-safe code
- Proper separation of concerns
- Reusable components

## Testing

To run tests:
```bash
flutter test
```

## Building for Production

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## Contributing

This is a template project. Feel free to use it as a base for your Flutter applications.

## License

This project is open source and available under the MIT License.

## Future Enhancements

- [ ] Local database integration (Hive/SQLite)
- [ ] Authentication and authorization
- [ ] Unit and widget tests
- [ ] Integration tests
- [ ] CI/CD pipeline
- [ ] Internationalization (i18n)
- [ ] Analytics integration
- [ ] Crash reporting

## Contact

For questions or suggestions, please open an issue in the repository.
