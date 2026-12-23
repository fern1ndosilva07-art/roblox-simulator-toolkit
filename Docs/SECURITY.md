# Security and production-readiness notes

## Server authority

The client sends only action requests. It never supplies a coin reward, upgrade price, power value, or profile payload. The server computes all economy changes.

## Data persistence limitations

This example uses Roblox DataStores through `GetAsync` and `UpdateAsync`, wrapped in `pcall`. It deliberately kicks a player if loading fails, rather than allowing default data to be saved over progress.

This is still a minimal example:
- It does not implement session locking.
- It does not coordinate simultaneous sessions across servers.
- It does not include schema migrations.
- It does not include a durable retry queue or budget-aware request scheduler.
- It does not guarantee a final save if Roblox services are unavailable during shutdown.

For a live game with meaningful player progress, use a mature profile/session-locking system, review Roblox's current DataStore guidance, and test failure scenarios.

## Remote events

The sample remotes accept no client-controlled numeric arguments. Keep that property when extending the project. Validate every new remote request, add appropriate rate limits, and never trust client-side UI checks.
