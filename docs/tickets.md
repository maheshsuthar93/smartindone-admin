# Tickets and Pull Requests

Use the task's acceptance criteria to scope the change. Link the relevant design and backend contract when supplied. For a new ticket, describe the affected users or roles, expected behavior, and how to verify it. Include relevant failure and permission cases.

1. Trace the requested behavior through the owning screen, view model, and API layers as applicable.
2. Identify dependencies on backend changes, API data, or design decisions early.
3. Implement the scoped change and validate it using the [testing guide](testing.md). For design-driven work, follow the [Figma handoff](figma.md).
4. In the pull request, link the ticket, summarize observable changes, and report verification and any outstanding dependency. Follow the branch and commit conventions specified by the team.

See [Contributing](../CONTRIBUTING.md) for the repository workflow.
