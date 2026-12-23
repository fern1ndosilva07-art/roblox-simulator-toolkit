# Roblox Simulator Toolkit

A small, open-source collection of reusable Luau modules and starter systems for Roblox simulator games.

**Status:** early-stage starter toolkit. It is intended for learning and adaptation, not a drop-in complete game.

## Included

- **PlayerData** — server-side profile defaults, safe loading/saving with `UpdateAsync`, and session state.
- **NumberFormat** — compact number formatting (`1.2K`, `3.4M`, etc.).
- **ClickService** — server-authoritative click/reward handling with a basic cooldown.
- **UpgradeConfig** — example upgrade definitions and cost scaling.
- **README installation guide** and a sample server bootstrap.

## Requirements

- Roblox Studio
- Basic familiarity with Luau and the Roblox Explorer
- A published test experience to test DataStores (enable *Studio Access to API Services* only in a separate test place)

## Quick start

1. Create a folder named `ReplicatedStorage/SimulatorToolkit`.
2. Copy the modules from `src/ReplicatedStorage/SimulatorToolkit` into that folder.
3. Copy `src/ServerScriptService/SimulatorServer.server.lua` into `ServerScriptService`.
4. Create a `RemoteEvent` named `ClickRequest` inside `ReplicatedStorage`.
5. Add a `leaderstats` UI or your own interface that listens to the `Coins` value.
6. Test in a private test experience before using it in a live game.

The server script expects a `ClickRequest` RemoteEvent. The server validates the request and awards coins; never award currency from a LocalScript.

## Project structure

```text
src/
  ReplicatedStorage/
    SimulatorToolkit/
      NumberFormat.lua
      UpgradeConfig.lua
  ServerScriptService/
    Modules/
      PlayerData.lua
      ClickService.lua
    SimulatorServer.server.lua
docs/
  SECURITY.md
  ROADMAP.md
```

## DataStore setup

`PlayerData` uses the DataStore name `SimulatorToolkit_PlayerData_v1`. DataStores work in published experiences. For Studio testing, enable API access in a separate test experience and avoid testing against production data.

## Contributing

Issues and pull requests are welcome. Please:
- describe the problem and expected behavior;
- include reproduction steps for bugs;
- keep rewards and progression server-authoritative;
- test changes in a private Roblox experience;
- never commit API keys, passwords, or private player data.

See [CONTRIBUTING.md](CONTRIBUTING.md) and [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).

## License

MIT — see [LICENSE](LICENSE).
