# Architecture Diagram

## Clean Architecture Flow

```
┌─────────────────────────────────────────────────────────────────┐
│                         PRESENTATION LAYER                       │
│                                                                  │
│  ┌──────────────┐      ┌──────────────┐      ┌──────────────┐ │
│  │              │      │              │      │              │ │
│  │   Todo List  │      │   Add Todo   │      │   Profile    │ │
│  │     Page     │      │     Page     │      │     Page     │ │
│  │              │      │              │      │              │ │
│  └──────┬───────┘      └──────┬───────┘      └──────────────┘ │
│         │                     │                                 │
│         │                     │                                 │
│  ┌──────▼───────┐      ┌──────▼───────┐                       │
│  │              │      │              │                        │
│  │  Todo BLoC   │      │ AddTodo BLoC │                       │
│  │              │      │              │                        │
│  │ Events/States│      │ Events/States│                       │
│  │              │      │              │                        │
│  └──────┬───────┘      └──────┬───────┘                       │
│         │                     │                                 │
└─────────┼─────────────────────┼─────────────────────────────────┘
          │                     │
          │                     │
┌─────────▼─────────────────────▼─────────────────────────────────┐
│                          DOMAIN LAYER                            │
│                    (Business Logic - Pure Dart)                  │
│                                                                  │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │                      Use Cases                            │  │
│  │                                                           │  │
│  │  ┌──────────────────┐      ┌──────────────────┐        │  │
│  │  │                  │      │                  │        │  │
│  │  │ GetTodosUseCase  │      │ AddTodoUseCase   │        │  │
│  │  │                  │      │                  │        │  │
│  │  └────────┬─────────┘      └────────┬─────────┘        │  │
│  │           │                         │                   │  │
│  └───────────┼─────────────────────────┼───────────────────┘  │
│              │                         │                       │
│  ┌───────────▼─────────────────────────▼───────────────────┐  │
│  │              Repository Interface                        │  │
│  │                                                           │  │
│  │              TodoRepository (abstract)                   │  │
│  │                                                           │  │
│  │  + getTodos(limit, skip): Either<Failure, List<Todo>>   │  │
│  │  + addTodo(todo, completed, userId): Either<Failure,..> │  │
│  │                                                           │  │
│  └───────────────────────────────────────────────────────────┘  │
│                                                                  │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │                      Entities                             │  │
│  │                                                           │  │
│  │                    TodoEntity                             │  │
│  │              (Pure Business Object)                       │  │
│  │                                                           │  │
│  └──────────────────────────────────────────────────────────┘  │
│                                                                  │
└──────────────────────────────┬───────────────────────────────────┘
                               │
                               │ implements
                               │
┌──────────────────────────────▼───────────────────────────────────┐
│                          DATA LAYER                              │
│                   (Framework & External APIs)                    │
│                                                                  │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │           Repository Implementation                       │  │
│  │                                                           │  │
│  │            TodoRepositoryImpl                             │  │
│  │                                                           │  │
│  │  implements TodoRepository                                │  │
│  │  - handles error mapping                                  │  │
│  │  - converts models to entities                            │  │
│  │                                                           │  │
│  └────────────────────┬──────────────────────────────────────┘  │
│                       │                                          │
│  ┌────────────────────▼──────────────────────────────────────┐  │
│  │              Remote Data Source                           │  │
│  │                                                           │  │
│  │          TodoRemoteDataSourceImpl                         │  │
│  │                                                           │  │
│  │  - makes API calls using Dio                              │  │
│  │  - throws exceptions on error                             │  │
│  │  - returns models                                         │  │
│  │                                                           │  │
│  └────────────────────┬──────────────────────────────────────┘  │
│                       │                                          │
│  ┌────────────────────▼──────────────────────────────────────┐  │
│  │                   Models                                  │  │
│  │                                                           │  │
│  │  TodoModel (extends TodoEntity)                           │  │
│  │  - JSON serialization                                     │  │
│  │  - fromJson / toJson                                      │  │
│  │  - toEntity() conversion                                  │  │
│  │                                                           │  │
│  │  TodoResponseModel                                        │  │
│  │  - API response wrapper                                   │  │
│  │                                                           │  │
│  └────────────────────┬──────────────────────────────────────┘  │
│                       │                                          │
└───────────────────────┼──────────────────────────────────────────┘
                        │
                        │ HTTP Requests
                        │
┌───────────────────────▼──────────────────────────────────────────┐
│                      EXTERNAL API                                │
│                                                                  │
│                   DummyJSON API                                  │
│                                                                  │
│  GET  /todos?limit=3&skip=10                                    │
│  POST /todos/add                                                 │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

## Dependency Injection Flow

```
┌────────────────────────────────────────────────────────────┐
│                        main.dart                            │
│                                                             │
│  1. Initialize Dependencies (GetIt)                         │
│  2. Setup BLoC Providers                                    │
│  3. Start App                                               │
│                                                             │
└─────────────────────────┬───────────────────────────────────┘
                          │
                          │ calls
                          │
┌─────────────────────────▼───────────────────────────────────┐
│              injection_container.dart                        │
│                                                             │
│  Register Dependencies:                                     │
│                                                             │
│  1. Core                                                    │
│     - Logger                                                │
│     - ApiClient                                             │
│                                                             │
│  2. Data Sources                                            │
│     - TodoRemoteDataSource                                  │
│                                                             │
│  3. Repositories                                            │
│     - TodoRepository                                        │
│                                                             │
│  4. Use Cases                                               │
│     - GetTodosUseCase                                       │
│     - AddTodoUseCase                                        │
│                                                             │
│  5. BLoCs (Factory)                                         │
│     - TodoBloc                                              │
│     - AddTodoBloc                                           │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

## Navigation Flow

```
┌─────────────────────────────────────────────────────────────┐
│                      App Router                              │
│                     (GoRouter)                               │
│                                                             │
│  ┌───────────────────────────────────────────────────────┐ │
│  │              Shell Route                              │ │
│  │       (Bottom Navigation Scaffold)                    │ │
│  │                                                       │ │
│  │  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐ │ │
│  │  │   /todos    │  │  /add-todo  │  │  /profile   │ │ │
│  │  │             │  │             │  │             │ │ │
│  │  │  Todo List  │  │  Add Todo   │  │   Profile   │ │ │
│  │  │    Page     │  │    Page     │  │    Page     │ │ │
│  │  │             │  │             │  │             │ │ │
│  │  └─────────────┘  └─────────────┘  └─────────────┘ │ │
│  │                                                       │ │
│  └───────────────────────────────────────────────────────┘ │
│                                                             │
│  Bottom Navigation Bar:                                     │
│  [Todos] [Add Todo] [Profile]                              │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

## BLoC Pattern Flow

```
┌─────────────────────────────────────────────────────────────┐
│                         UI (Widget)                          │
└─────────────────────────┬───────────────────────────────────┘
                          │
                          │ 1. User Action
                          │
┌─────────────────────────▼───────────────────────────────────┐
│                         Event                                │
│                                                             │
│  LoadTodosEvent(limit: 3, skip: 10)                        │
│                                                             │
└─────────────────────────┬───────────────────────────────────┘
                          │
                          │ 2. Dispatch
                          │
┌─────────────────────────▼───────────────────────────────────┐
│                         BLoC                                 │
│                                                             │
│  on<LoadTodosEvent>((event, emit) {                        │
│    emit(TodoLoading());                                     │
│    result = useCase.call();                                 │
│    emit(TodoLoaded(todos));                                 │
│  });                                                        │
│                                                             │
└─────────────────────────┬───────────────────────────────────┘
                          │
                          │ 3. Call
                          │
┌─────────────────────────▼───────────────────────────────────┐
│                      Use Case                                │
│                                                             │
│  GetTodosUseCase.call()                                     │
│    → repository.getTodos()                                  │
│                                                             │
└─────────────────────────┬───────────────────────────────────┘
                          │
                          │ 4. Execute
                          │
┌─────────────────────────▼───────────────────────────────────┐
│                     Repository                               │
│                                                             │
│  TodoRepositoryImpl.getTodos()                              │
│    → remoteDataSource.getTodos()                            │
│    → convert models to entities                             │
│    → handle errors                                          │
│                                                             │
└─────────────────────────┬───────────────────────────────────┘
                          │
                          │ 5. API Call
                          │
┌─────────────────────────▼───────────────────────────────────┐
│                   Data Source                                │
│                                                             │
│  TodoRemoteDataSourceImpl.getTodos()                        │
│    → apiClient.get('/todos')                                │
│    → parse JSON to models                                   │
│                                                             │
└─────────────────────────┬───────────────────────────────────┘
                          │
                          │ 6. Return Data
                          │
┌─────────────────────────▼───────────────────────────────────┐
│                        State                                 │
│                                                             │
│  TodoLoaded(todos: [...])                                   │
│                                                             │
└─────────────────────────┬───────────────────────────────────┘
                          │
                          │ 7. Update UI
                          │
┌─────────────────────────▼───────────────────────────────────┐
│                      UI (Widget)                             │
│                                                             │
│  BlocBuilder<TodoBloc, TodoState>(                          │
│    builder: (context, state) {                              │
│      if (state is TodoLoaded) {                             │
│        return ListView(todos);                              │
│      }                                                      │
│    }                                                        │
│  )                                                          │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

## Error Handling Flow

```
┌─────────────────────────────────────────────────────────────┐
│                      API Error                               │
│                                                             │
│  Network timeout / Server error / Invalid response          │
│                                                             │
└─────────────────────────┬───────────────────────────────────┘
                          │
                          │ throws
                          │
┌─────────────────────────▼───────────────────────────────────┐
│                     Exception                                │
│                                                             │
│  NetworkException / ServerException                         │
│                                                             │
└─────────────────────────┬───────────────────────────────────┘
                          │
                          │ caught by
                          │
┌─────────────────────────▼───────────────────────────────────┐
│                    Repository                                │
│                                                             │
│  try {                                                      │
│    result = dataSource.getTodos();                          │
│  } catch (e) {                                              │
│    return Left(NetworkFailure(e.message));                  │
│  }                                                          │
│                                                             │
└─────────────────────────┬───────────────────────────────────┘
                          │
                          │ returns Either<Failure, Data>
                          │
┌─────────────────────────▼───────────────────────────────────┐
│                      Use Case                                │
│                                                             │
│  Either<Failure, List<TodoEntity>>                          │
│                                                             │
└─────────────────────────┬───────────────────────────────────┘
                          │
                          │ fold
                          │
┌─────────────────────────▼───────────────────────────────────┐
│                        BLoC                                  │
│                                                             │
│  result.fold(                                               │
│    (failure) => emit(TodoError(failure.message)),           │
│    (todos) => emit(TodoLoaded(todos)),                      │
│  );                                                         │
│                                                             │
└─────────────────────────┬───────────────────────────────────┘
                          │
                          │ emit state
                          │
┌─────────────────────────▼───────────────────────────────────┐
│                         UI                                   │
│                                                             │
│  if (state is TodoError) {                                  │
│    show error message with retry button                     │
│  }                                                          │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

## Key Principles Illustrated

1. **Dependency Rule**: Dependencies point inward
   - Presentation → Domain ← Data
   - Domain has no dependencies on outer layers

2. **Single Responsibility**: Each component has one job
   - BLoC: State management
   - Use Case: Business operation
   - Repository: Data access
   - Data Source: API calls

3. **Dependency Inversion**: Depend on abstractions
   - Repository interface in Domain
   - Implementation in Data layer
   - Injected via GetIt

4. **Separation of Concerns**: Clear boundaries
   - UI doesn't know about API
   - Domain doesn't know about Flutter
   - Data doesn't know about UI

5. **Testability**: Easy to mock and test
   - Each layer can be tested independently
   - Dependencies are injected
   - Pure functions in domain layer
