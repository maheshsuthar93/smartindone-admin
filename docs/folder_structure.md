# Folder Structure

| Path from repository root | Responsibility |
| --- | --- |
| `apps/smartcutapp/lib/main.dart` | App entry point and dependency bootstrap |
| `apps/smartcutapp/lib/core/` | Networking, failures, roles, router, theme, enums, extensions, and responsive helpers |
| `apps/smartcutapp/lib/features/` | Feature code and the `features.dart` export barrel |
| `apps/smartcutapp/lib/shared/` | Shared models, screens, and reusable widgets |
| `apps/smartcutapp/assets/` | App images and fonts declared in the app pubspec |
| `apps/smartcutapp/test/` | App tests, including feature and shared widget tests |
| `packages/sheet_viewer/lib/sheet_viewer.dart` | Public viewer API, with implementation in `lib/src/` |
| `packages/sheet_viewer/test/` | Viewer package tests |
| `docs/` | Repository documentation |

Within a feature, put remote sources and serialized models in `data/`, repository contracts and use cases in `domain/`, and views, view models, and feature-specific widgets in `presentation/`. Match the feature's existing view model directory spelling, commonly `viewmodels/` or `view_models/`. Keep registration in its feature injection file. Generated route and model companions live next to their source declarations. See [feature patterns](patterns.md).
