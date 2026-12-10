# Observed Waits in the UI Tests

The channel watcher tests polled every 10 ms for up to ten seconds. They now use ChaosTesting 2.0's `waitUntil`, which wakes when the `@Observable` watcher changes instead of on a timer, and still fails the test, at the waiting line, if the condition never holds.

- `LoggerTests` depends on ChaosTesting 2.0.0 on Apple platforms only. Only the SwiftUI-backed tests use it, and Linux skips those.
- The tests keep their own `TestSettings`, a `ManagerSettings` fake; the module's own type shadows ChaosTesting's `UserDefaults`-based one.
