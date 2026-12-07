# Feature Patterns

The common request flow is view → Provider view model → use case → repository → data source → API client. See [architecture](architecture.md) for layer responsibilities. Extend an existing feature in its established style.

## Add or change a data operation

1. Confirm the request and response with the backend. Reuse shared models, typed enums, and request infrastructure where the contract matches.
2. Update the remote source and Freezed/JSON models. In layered features, expose the operation through the repository contract and implementation and give it a single-purpose use case.
3. Register added dependencies in the feature injection file. Wire new feature initializers into `main.dart`.
4. Handle success and failure in the view model. Reuse shared controls in the view and refresh the owning list after successful mutations when that list displays the changed data.
5. For a new screen, add the feature export and typed route. Update navigation and role mapping where the entry point requires them.
6. Regenerate changed companions and validate the affected flow, including failures and return navigation where relevant.

See [networking](networking.md), [dependency injection](dependency_injection.md), [navigation](navigation.md), and [testing](testing.md).
