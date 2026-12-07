# Networking

The admin app uses `ApiClient` and `DioClient` in `apps/smartcutapp/lib/core/network/`. Configure the host through the `API_BASE_URL` Dart define as shown in the [README](../README.md).

- Put endpoint and request construction in the owning remote data source. Confirm paths, fields, filters, and pagination against the backend contract.
- Use the existing `ApiResponse<T>` and pagination models where the response matches. Use Freezed and JSON serialization for feature models. Reuse typed enums and map backend values consistently.
- Follow the feature's existing error handling. Layered repositories commonly return `Either<Failure, T>`. Reuse the Dio failure mapping and established API feedback so users can act on errors.
- Keep tokens in secure storage and use the shared `AuthInterceptor` for authenticated requests. Keep credentials and sensitive payloads out of diagnostics.
- Follow nearby upload or download operations for multipart bodies and binary responses. Match the backend's field names and content types.

See [feature patterns](patterns.md) for the layers above the data source.
