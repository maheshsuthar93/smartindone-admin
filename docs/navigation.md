# Navigation

The app uses typed GoRouter routes under `apps/smartcutapp/lib/core/router/`. Declare main app routes in `app_routes.dart` and authentication routes in `auth_routes.dart`. `route_config.dart` assembles the router and handles authentication and role redirects. Regenerate `route_config.g.dart` from the declarations.

Choose the route's parent based on whether the view belongs in the `BasePage` shell. Use the generated route helpers for navigation. Use `go` for destination changes and `push` for screens that return to the caller. Keep parameters consistent with neighboring routes. Use path or query parameters for data required when a URL is opened directly, and handle missing optional route data.

For new modules, review `core/auth/role_access.dart` and the shell's menu entries. Verify direct URL access, redirects, exact menu selection, and back navigation. Backend authorization controls access to API data.
