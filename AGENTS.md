# Repository Agent Guide

- `apps/smartcutapp/` owns the Flutter admin app. Read its [agent guide](apps/smartcutapp/AGENTS.md) before changing app code.
- `packages/sheet_viewer/` owns the reusable viewer. Read its [agent guide](packages/sheet_viewer/AGENTS.md) before changing package code.
- `docs/` contains architecture and workflow references. Keep commands scoped to the app or package that owns the change.

Read [project-specific rules](PROJECT_AGENT_RULES.md) alongside this guide. Follow the closest nested guide for conventions specific to that subtree.

| Work | Read first |
| --- | --- |
| Feature or architecture | [Architecture](docs/architecture.md), [folders](docs/folder_structure.md), [patterns](docs/patterns.md) |
| State, services, or routing | [State](docs/state_management.md), [injection](docs/dependency_injection.md), [routing](docs/navigation.md) |
| API or model change | [Networking](docs/networking.md) |
| UI change | [Design system](docs/design_system.md), [accessibility](docs/accessibility.md), and [Figma](docs/figma.md) when a design is supplied |
| Scope and validation | [Tickets](docs/tickets.md), [testing](docs/testing.md) |

Keep changes in the owning feature or package. Follow adjacent naming, formatting, and error handling. Update source declarations and regenerate companions when generated code needs to change. Verify API details against the backend contract and record unresolved assumptions.

Format changed Dart files. Use focused tests or analysis appropriate to the change and report results and environment limitations. For documentation changes, verify references, paths, and commands against the repository.
