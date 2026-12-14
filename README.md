# INIEGO HUB v1.3.0 — Authorized Roblox project

This is a ready-to-import Roblox Studio project for an experience you own or are authorized to modify.

## Important
- This is **not** an executor exploit and does not inject into Ride a Pet.
- It cannot bypass another game's server checks or force instant hatching.
- Roblox Studio is required to import and test this project (Windows/macOS). The ordinary Roblox Android app cannot load external `.lua` files.
- Egg collection and hatch completion are server-authoritative. The demo hatch duration is configurable in `src/Server/EggService.server.lua`.

## Import
1. Install Roblox Studio on a supported Windows or macOS computer.
2. Install Rojo and open this folder as a Rojo project.
3. Run `rojo serve` and connect from the Rojo Studio plugin, or run `rojo build -o INIEGO-HUB.rbxlx`.
4. In Studio, test with **Play**. The server script creates the required RemoteFunction automatically.

## Project features
- Mobile-friendly INIEGO HUB interface
- Egg scan and newest-egg selection using `CollectibleEgg` tag and `ReleaseOrder` attribute
- Server-validated egg collection within a configured range
- Timed hatch flow; no timer bypass
- Teleport buttons for destinations configured by the experience owner
- Pet inventory demo scaffold
- Auto-farm scaffold intentionally disabled until the owner defines legitimate game-specific rules

## Egg setup in your own experience
Tag each egg Model or BasePart with `CollectibleEgg` using CollectionService. Set:
- `ReleaseOrder` (number; higher means newer)
- `IsAvailable` (boolean, optional; defaults to true)

Place eggs within `MAX_COLLECT_DISTANCE` of the player. Configure destination positions in `src/Server/HubConfig.lua`.

This package is source code, not a published GitHub RAW loader. Publish it to your own repository only after testing and reviewing it.
