# Folder Structure Documentation

## Complete Project Structure

```
mobile_template/
│
├── android/                                    # Android platform files
├── ios/                                        # iOS platform files
├── linux/                                      # Linux platform files
├── macos/                                      # macOS platform files
├── web/                                        # Web platform files
├── windows/                                    # Windows platform files
│
├── lib/                                        # Main application code
│   │
│   ├── core/                                   # Core functionality (shared across features)
│   │   │
│   │   ├── constants/                          # App-wide constants
│   │   │   └── api_constants.dart              # API URLs, limits, and constants
│   │   │
│   │   ├── di/                                 # Dependency Injection
│   │   │   └── injection_container.dart        # GetIt service locator setup
│   │   │
│   │   ├── error/                              # Error handling
│   │   │   ├── exceptions.dart                 # Custom exception classes
│   │   │   └── failures.dart                   # Failure classes for error handling
│   │   │
│   │   ├── navigation/                         # Navigation setup
│   │   │   ├── app_router.dart                 # GoRouter configuration
│   │   │   └── bottom_nav_scaffold.dart        # Bottom navigation bar wrapper
│   │   │
│   │   ├── network/                            # Network layer
│   │   │   └── api_client.dart                 # Dio HTTP client with interceptors
│   │   │
│   │   ├── theme/                              # Theming
│   │   │   └── app_theme.dart                  # Light/Dark theme configuration
│   │   │
│   │   └── utils/                              # Utility functions (empty for now)
│   │
│   ├── features/                               # Feature modules (Clean Architecture)
│   │   │
│   │   ├── todo/                               # Todo feature
│   │   │   │
│   │   │   ├── data/                           # Data Layer
│   │   │   │   │
│   │   │   │   ├── datasources/                # Data sources
│   │   │   │   │   └── todo_remote_datasource.dart
│   │   │   │   │       # Remote API calls for todos
│   │   │   │   │
│   │   │   │   ├── models/                     # Data models
│   │   │   │   │   ├── todo_model.dart         # Todo data model
│   │   │   │   │   ├── todo_model.g.dart       # Generated JSON serialization
│   │   │   │   │   ├── todo_response_model.dart # API response model
│   │   │   │   │   └── todo_response_model.g.dart
│   │   │   │   │
│   │   │   │   └── repositories/               # Repository implementations
│   │   │   │       └── todo_repository_impl.dart
│   │   │   │           # Concrete implementation of TodoRepository
│   │   │   │
│   │   │   ├── domain/                         # Domain Layer (Business Logic)
│   │   │   │   │
│   │   │   │   ├── entities/                   # Business entities
│   │   │   │   │   └── todo_entity.dart        # Todo business object
│   │   │   │   │
│   │   │   │   ├── repositories/               # Repository interfaces
│   │   │   │   │   └── todo_repository.dart    # Abstract repository contract
│   │   │   │   │
│   │   │   │   └── usecases/                   # Use cases (business operations)
│   │   │   │       ├── get_todos_usecase.dart  # Fetch todos use case
│   │   │   │       └── add_todo_usecase.dart   # Add todo use case
│   │   │   │
│   │   │   └── presentation/                   # Presentation Layer (UI)
│   │   │       │
│   │   │       ├── bloc/                       # BLoC state management
│   │   │       │   ├── todo_bloc.dart          # Todo BLoC
│   │   │       │   ├── todo_event.dart         # Todo events
│   │   │       │   └── todo_state.dart         # Todo states
│   │   │       │
│   │   │       ├── pages/                      # Screen widgets
│   │   │       │   └── todo_list_page.dart     # Todo list screen
│   │   │       │
│   │   │       └── widgets/                    # Reusable widgets
│   │   │           └── todo_item_widget.dart   # Todo list item widget
│   │   │
│   │   ├── add_todo/                           # Add Todo feature
│   │   │   └── presentation/                   # Presentation Layer only
│   │   │       │
│   │   │       ├── bloc/                       # BLoC state management
│   │   │       │   ├── add_todo_bloc.dart      # Add Todo BLoC
│   │   │       │   ├── add_todo_event.dart     # Add Todo events
│   │   │       │   └── add_todo_state.dart     # Add Todo states
│   │   │       │
│   │   │       ├── pages/                      # Screen widgets
│   │   │       │   └── add_todo_page.dart      # Add todo form screen
│   │   │       │
│   │   │       └── widgets/                    # Reusable widgets (empty)
│   │   │
│   │   └── profile/                            # Profile feature
│   │       └── presentation/                   # Presentation Layer only
│   │           └── pages/                      # Screen widgets
│   │               └── profile_page.dart       # Profile screen (mock UI)
│   │
│   └── main.dart                               # Application entry point
│
├── test/                                       # Test files
│
├── .gitignore                                  # Git ignore rules
├── analysis_options.yaml                       # Dart analyzer options
├── pubspec.yaml                                # Dependencies and metadata
├── pubspec.lock                                # Locked dependency versions
├── README.md                                   # Project documentation
├── FOLDER_STRUCTURE.md                         # This file
└── notes.txt                                   # Project requirements

```

## Layer Responsibilities

### 1. Presentation Layer (`presentation/`)
**Purpose**: Handle UI and user interactions

**Components**:
- **BLoC**: Manages state and business logic for UI
  - `*_bloc.dart`: Main BLoC class
  - `*_event.dart`: User actions/events
  - `*_state.dart`: UI states
- **Pages**: Full screen widgets
- **Widgets**: Reusable UI components

**Rules**:
- Only depends on Domain layer
- Never imports Data layer directly
- Handles UI state management
- Dispatches events to BLoC
- Reacts to state changes

### 2. Domain Layer (`domain/`)
**Purpose**: Contains business logic and rules (framework-independent)

**Components**:
- **Entities**: Pure business objects (no JSON, no framework dependencies)
- **Repositories**: Abstract interfaces (contracts)
- **Use Cases**: Single-purpose business operations

**Rules**:
- No dependencies on other layers
- No Flutter/Dart framework dependencies
- Pure Dart code only
- Defines contracts (interfaces)
- Contains business rules

### 3. Data Layer (`data/`)
**Purpose**: Handle data operations and external sources

**Components**:
- **Data Sources**: API calls, database operations
  - `*_remote_datasource.dart`: API interactions
  - `*_local_datasource.dart`: Local storage (if needed)
- **Models**: Data transfer objects with JSON serialization
- **Repositories**: Concrete implementations of domain repositories

**Rules**:
- Implements Domain layer interfaces
- Handles data transformation (Model ↔ Entity)
- Manages API calls and caching
- Error handling and exceptions
- Never imported by Presentation layer directly

## Core Module (`core/`)

### Purpose
Shared functionality used across multiple features

### Components

1. **constants/**: App-wide constants
   - API endpoints
   - Configuration values
   - Magic numbers

2. **di/**: Dependency Injection
   - Service locator setup
   - Dependency registration
   - Factory methods

3. **error/**: Error Handling
   - Custom exceptions
   - Failure classes
   - Error mapping

4. **navigation/**: Navigation Setup
   - Route configuration
   - Navigation helpers
   - Deep linking

5. **network/**: Network Layer
   - HTTP client setup
   - Interceptors
   - Request/Response logging

6. **theme/**: Theming
   - Color schemes
   - Text styles
   - Component themes

7. **utils/**: Utility Functions
   - Helper methods
   - Extensions
   - Formatters

## Feature Module Structure

Each feature follows Clean Architecture:

```
feature_name/
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
└── presentation/
    ├── bloc/
    ├── pages/
    └── widgets/
```

## Dependency Flow

```
Presentation Layer
       ↓ (depends on)
Domain Layer
       ↑ (implements)
Data Layer
```

**Key Principle**: Dependencies point inward
- Presentation depends on Domain
- Data implements Domain interfaces
- Domain depends on nothing

## File Naming Conventions

- **Entities**: `*_entity.dart`
- **Models**: `*_model.dart`
- **Repositories (interface)**: `*_repository.dart`
- **Repositories (impl)**: `*_repository_impl.dart`
- **Data Sources**: `*_datasource.dart` or `*_remote_datasource.dart`
- **Use Cases**: `*_usecase.dart` or `get_*_usecase.dart`
- **BLoC**: `*_bloc.dart`, `*_event.dart`, `*_state.dart`
- **Pages**: `*_page.dart`
- **Widgets**: `*_widget.dart`

## Adding a New Feature

1. Create feature folder in `lib/features/`
2. Add three layers: `data/`, `domain/`, `presentation/`
3. Start with Domain layer:
   - Define entities
   - Create repository interface
   - Write use cases
4. Implement Data layer:
   - Create models
   - Implement data sources
   - Implement repository
5. Build Presentation layer:
   - Create BLoC (events, states, bloc)
   - Design pages
   - Build widgets
6. Register dependencies in `injection_container.dart`
7. Add routes in `app_router.dart`

## Best Practices

1. **Single Responsibility**: Each class has one job
2. **Dependency Inversion**: Depend on abstractions, not concretions
3. **Separation of Concerns**: Clear boundaries between layers
4. **Testability**: Easy to test each layer independently
5. **Scalability**: Easy to add new features
6. **Maintainability**: Clear structure, easy to navigate

## Common Patterns

### Repository Pattern
```dart
// Domain: Interface
abstract class TodoRepository {
  Future<Either<Failure, List<TodoEntity>>> getTodos();
}

// Data: Implementation
class TodoRepositoryImpl implements TodoRepository {
  final TodoRemoteDataSource remoteDataSource;
  
  @override
  Future<Either<Failure, List<TodoEntity>>> getTodos() {
    // Implementation
  }
}
```

### Use Case Pattern
```dart
class GetTodosUseCase {
  final TodoRepository repository;
  
  Future<Either<Failure, List<TodoEntity>>> call() {
    return repository.getTodos();
  }
}
```

### BLoC Pattern
```dart
// Event
abstract class TodoEvent {}
class LoadTodosEvent extends TodoEvent {}

// State
abstract class TodoState {}
class TodoLoading extends TodoState {}
class TodoLoaded extends TodoState {
  final List<TodoEntity> todos;
}

// BLoC
class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final GetTodosUseCase getTodosUseCase;
  
  TodoBloc({required this.getTodosUseCase}) : super(TodoInitial()) {
    on<LoadTodosEvent>(_onLoadTodos);
  }
}
```

## Summary

This structure provides:
- ✅ Clear separation of concerns
- ✅ Easy to test
- ✅ Scalable architecture
- ✅ Maintainable codebase
- ✅ Framework independence
- ✅ Reusable components
- ✅ SOLID principles
