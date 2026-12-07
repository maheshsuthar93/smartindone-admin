# Dependency Injection

GetIt is the app's service registry. `apps/smartcutapp/lib/core/core_injection.dart` defines `sl` and `initCore()`. App startup awaits core registration, then calls feature registration functions from `apps/smartcutapp/lib/main.dart`.

1. Register the feature dependencies in its injection file. Register the data source, repository, and use cases when the feature uses those layers.
2. Pass dependencies through constructors. Use lazy singletons for reusable dependencies when their state can safely be shared. Use factories for page-owned view models whose state should start fresh.
3. Add the feature initializer to `init()` in `main.dart` after any dependencies it needs. Follow neighboring feature exports in `features.dart`.
4. Resolve page dependencies at the provider boundary. A provider that creates a notifier owns disposal. Use the existing-instance provider constructor when passing an already-owned notifier.

For isolated tests, pass fakes through constructors. If a test registers dependencies in GetIt, reset its registrations between tests. See [state management](state_management.md).
