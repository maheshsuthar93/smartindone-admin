# SmartIndOne Flutter Admin

The admin application lives in [apps/smartcutapp](apps/smartcutapp/). Its Dart package is named `board_cut`. The app uses [sheet_viewer](packages/sheet_viewer/) through a local path dependency to display sheet layouts.

## Run the app

From the repository root, use the Flutter version pinned in [the app's FVM configuration](apps/smartcutapp/.fvmrc):

```sh
cd apps/smartcutapp
fvm install
fvm flutter pub get
fvm flutter run -d chrome
```

With the pinned SDK on your PATH, use `flutter` and `dart` directly. The entry point is `lib/main.dart`. Run the backend separately. The API defaults to `http://localhost:3000` or `http://10.0.2.2:3000` on Android. Set a reachable host when running on a physical device or using a different backend:

```sh
fvm flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:3000
```

## Development commands

Run these from `apps/smartcutapp/`:

```sh
fvm flutter analyze
fvm flutter test
fvm flutter build web
```

After changing Freezed models, JSON serialization, or typed routes, regenerate their companion files:

```sh
fvm dart run build_runner build --delete-conflicting-outputs
```

For sheet viewer work, run Flutter commands from `packages/sheet_viewer/` with a compatible SDK. See the [package README](packages/sheet_viewer/README.md).

## Documentation

- [Contributing](CONTRIBUTING.md), [repository agent guide](AGENTS.md), and [project-specific agent rules](PROJECT_AGENT_RULES.md)
- [Architecture](docs/architecture.md), [folder structure](docs/folder_structure.md), and [feature patterns](docs/patterns.md)
- [State management](docs/state_management.md), [dependency injection](docs/dependency_injection.md), [navigation](docs/navigation.md), and [networking](docs/networking.md)
- [Design system](docs/design_system.md), [accessibility](docs/accessibility.md), and [Figma handoff](docs/figma.md)
- [Testing](docs/testing.md) and [tickets](docs/tickets.md)
