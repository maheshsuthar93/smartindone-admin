# Figma Handoff

Use the frame supplied with the task. Identify the route or dialog, relevant screen sizes, and the states the design covers. Refer to the current app for conventions around validation, empty data, failures, and permission-aware actions.

## Before implementation

Map frame elements to [theme tokens and shared controls](design_system.md). Check which header and layout responsibilities belong to `BasePage`. Identify supplied assets that need to be declared in the app pubspec. Resolve material differences between the frame and task requirements before committing to a layout.

## Before review

Compare the implemented screen with the supplied frame at the applicable sizes. Check typography, spacing, assets, focus, and overflow. Exercise the implemented loading, empty, failure, and disabled states where relevant. Include screenshots or a short description of intentional design differences in the review. See [accessibility](accessibility.md) and [testing](testing.md).
