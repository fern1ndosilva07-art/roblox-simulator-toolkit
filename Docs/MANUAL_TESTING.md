# Manual testing checklist

Run these checks in a separate, published test experience. Do not test against a live game's production data.

## Setup
- [ ] Sync with Rojo or manually copy the source tree into the matching Roblox services.
- [ ] Confirm the server bootstrap runs without errors.
- [ ] Confirm the server creates `SimulatorToolkit/Remotes`.
- [ ] Confirm `leaderstats` contains Coins, Clicks, ClickPower, and Rebirths.

## Gameplay
- [ ] Click and verify the server increments Coins and Clicks.
- [ ] Send rapid click requests and verify the server cooldown limits rewards.
- [ ] Earn enough coins and press U to buy Click Power.
- [ ] Verify an upgrade cannot be purchased without enough coins.
- [ ] Earn enough coins and press R to rebirth.
- [ ] Verify rebirth resets the intended values and increments Rebirths.
- [ ] Verify the client cannot choose its own reward amount (the remotes accept no arguments).

## Persistence
- [ ] Enable API access only in the test experience.
- [ ] Join, earn coins, leave, and rejoin.
- [ ] Verify values persist after a successful save.
- [ ] Temporarily test a DataStore load failure and verify the player is not allowed to overwrite saved data with defaults.

Record Roblox Studio version, test date, and any failures when reporting results.
