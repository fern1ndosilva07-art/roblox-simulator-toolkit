# Roblox Simulator Toolkit

Reusable, server-authoritative Luau building blocks for Roblox simulator experiences.

> **Project status:** early development (`0.2.0`). This is a starter toolkit, not a production-ready framework. It has not yet been validated in a published Roblox experience.

## Features

- Server-owned player data with loading, saving, autosaving, and basic validation.
- Server-authoritative click rewards with a cooldown.
- Configurable click-power upgrades and rebirth progression.
- Compact number formatting (`1.2K`, `3.4M`, `2B`).
- Example client request script and a Rojo project file.
- Contribution guidelines, security notes, and a manual test checklist.

## Requirements

- Roblox Studio.
- (Optional) [Rojo](https://rojo.space/) to sync this project from files.
- Basic Luau knowledge.

## Install with Rojo

1. Install Rojo and open a terminal in the project directory.
2. Run `rojo serve`.
3. Connect from the Rojo plugin in Roblox Studio.
4. Sync the project into a **new test place**, not a live production place.
5. Publish the test place and enable **Game Settings → Security → Enable Studio Access to API Services** only if you need to test DataStores in Studio.

If you do not use Rojo, manually copy the contents of `src/ReplicatedStorage` and `src/ServerScriptService` into the matching Roblox services. Create the folders shown in the tree.

## Project structure

```text
src/
  ReplicatedStorage/
    SimulatorToolkit/
      Config/
        UpgradeConfig.lua
      Shared/
        NumberFormat.lua
      Remotes/
        (created by the server bootstrap)
  ServerScriptService/
    SimulatorToolkit/
      Services/
        DataService.lua
        SimulatorService.lua
      Bootstrap.server.lua
  StarterPlayer/
    StarterPlayerScripts/
      ExampleClient.client.lua
docs/
  MANUAL_TESTING.md
  SECURITY.md
  ROADMAP.md
```

## Quick start

1. Sync or copy the project into a separate Roblox test experience.
2. Start a local server with at least one client in Studio.
3. The server bootstrap creates the required `RemoteEvent` instances.
4. The example client sends click requests and upgrade/rebirth requests.
5. Watch the `leaderstats` values (`Coins`, `Clicks`, `ClickPower`, `Rebirths`).
6. Follow `docs/MANUAL_TESTING.md` before using any code in a real experience.

## Important design notes

- The client sends **requests**, never reward amounts or player data.
- The server validates requests, applies cooldowns, calculates prices, and changes progression.
- DataStore operations are wrapped in `pcall` and use `UpdateAsync`.
- This sample does **not** implement session locking, cross-server profile coordination, data migrations, or a durable retry queue. For a live game with valuable player progress, use a mature profile/session-locking solution and conduct a full security review.
- DataStore limits and failures are possible. Always test in a separate experience.

## Contributing

Contributions are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md), follow the [Code of Conduct](CODE_OF_CONDUCT.md), and include test steps with pull requests.

Good first issues are listed in [ROADMAP.md](docs/ROADMAP.md). Please do not claim compatibility or performance results unless you have tested them.

## License

MIT. See [LICENSE](LICENSE).
