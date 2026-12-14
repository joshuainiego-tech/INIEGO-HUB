# INIEGO HUB v1.3.1

Ready-to-import Rojo source project for a Roblox experience you own or are authorized to modify.

## Important limitations
- This is not an executor exploit and does not inject into Ride a Pet.
- It cannot bypass another game's server checks or force instant hatching.
- Roblox Studio is required to build and test the experience. The standard Roblox Android app cannot load external Lua files.
- Rojo is a community tool that builds/syncs source into Roblox Studio; see https://create.roblox.com/docs/projects/rojo.

## Install / build
1. Use a Windows or macOS computer with Roblox Studio.
2. Install Rojo and the Rojo Studio plugin.
3. From this project folder run: `rojo build default.project.json -o INIEGO-HUB.rbxl`
4. Open `INIEGO-HUB.rbxl` in Roblox Studio and press Play.

## Egg setup in your own experience
Tag egg Models or BaseParts with `CollectibleEgg` using CollectionService.
Set `ReleaseOrder` (number; higher = newer). `IsAvailable` can be omitted or set true.
Eggs must be within 20 studs of the player.

## Included
- Mobile-friendly draggable hub UI
- Newest-egg scan and collection
- Server-validated collection and hatch countdown
- Hatch claim after the timer finishes
- Server-side teleport to configured destinations
- Basic in-memory demo pet inventory

The pet inventory is a demo and resets when the server session ends. No persistence or real game-specific pet economy is included.
