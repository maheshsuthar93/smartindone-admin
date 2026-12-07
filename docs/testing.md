# Testing

Use the Flutter toolchain and the tests under the owning app or package. From `apps/smartcutapp/`:

```sh
fvm flutter analyze
fvm flutter test
fvm flutter test test/shared/presentation/widgets/text_form_field_widget_test.dart
```

Run `flutter test` from `packages/sheet_viewer/` for viewer changes with a compatible SDK.

| Change | Useful verification |
| --- | --- |
| Model or API mapping | Check JSON, nullable fields, enum values, and failure mapping with representative payloads. |
| View model | Use fake dependencies to exercise success, failure, and relevant refresh or pagination behavior. |
| Form or widget | Exercise validation, callbacks, and relevant loading and empty states. |
| Route or permissions | Check allowed and denied roles, direct URL entry, and back navigation. |
| User workflow | Run the app with a suitable backend and confirm the changed flow and resulting data. |

For web compilation use `fvm flutter build web` from the app directory. For Markdown changes, check that paths, links, and commands match the repository. Record which checks were run.
