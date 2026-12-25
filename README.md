# Roblox Game Helper NPC

This project adds a stationary helper NPC to a Roblox experience you own. The
server creates a simple R6-style character and places it beside the first
`SpawnLocation` in `Workspace`. If the place has no `SpawnLocation`, it appears
near the world origin.

## Install in Roblox Studio

1. Open your experience in Roblox Studio.
2. In Explorer, select `ServerScriptService`.
3. Insert a new **Script** and paste in the contents of
   [`SpawnHelperNPC.server.lua`](SpawnHelperNPC.server.lua).
4. Press **Play** to verify that **Game Helper** appears by the spawn point.

The NPC is created on the server once per game server. Edit the script's part
colors or display name to customize its appearance.
