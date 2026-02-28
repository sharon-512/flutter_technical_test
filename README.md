# Real-Time Task Collaboration App (Flutter Technical Test)

## Overview
This project is a lightweight real-time task collaboration app inspired by tools like Trello/Asana.  
The focus of the implementation was on scalable architecture, clean code structure, and maintainability rather than just UI completion.

## Architecture
The app follows a feature-first Clean Architecture approach:

- presentation: UI and BLoC (no direct API calls)
- domain: entities, repository contracts, and use cases
- data: models, datasources, and repository implementations

Core shared modules:
- `core/error` – failure handling
- `core/network` – mock API simulation
- `core/di` – dependency injection using get_it
- `core/utils` – logging, helpers, and notification contracts
- `shared` – reusable widgets and theming

This separation ensures the UI, business logic, and data layers remain independent and testable.

## State Management Choice (BLoC)
BLoC was selected because the app contains multiple asynchronous flows such as:
- project loading
- drag-and-drop task updates
- task mutations
- authentication state

Using BLoC helps maintain predictable state transitions and keeps business logic outside the widget layer.

## Implemented Features
- Mock Authentication (email/password)
- Project Dashboard (create, edit, delete, select)
- Kanban Task Board:
  - To Do / In Progress / Done columns
  - Drag-and-drop between columns (LongPressDraggable + DragTarget)
- Task Details:
  - title, description, due date, priority, comments
- Notification Architecture:
  - Mock local notification service
  - Push notification gateway (mock, scalable for Firebase)

## Scalability & Design Decisions
- Repository pattern to abstract data sources
- Remote + Local datasource split for future offline support
- UseCases to keep BLoCs lightweight and focused
- get_it used for dependency injection and modular replacement
- JSON-ready models to support future REST/Firebase integration

## Firebase Integration (Planned)
Current implementation uses mock services to keep the architecture testable.
To integrate Firebase:
1. Add firebase_core and firebase_auth
2. Initialize Firebase before app startup
3. Replace AuthRemoteDataSource with Firebase-based implementation
4. Map Firebase User to AppUser model

## Testing
Included:
- Unit tests (UseCase & Repository examples)
- Basic widget test (startup screen rendering)

## How to Run
```bash
flutter pub get
flutter test
flutter run