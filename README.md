# Minecraft CC Projects

ComputerCraft (CC: Tweaked) builds. Each folder is one project with its own installer.

## Space Voyage
3D visualizer: fly through space past planets, UFOs, rockets, comets, asteroids and nebulae toward a wireframe shape that warps through 14 forms, each in its own colour. Made for an 8x6 advanced monitor (works on any size).

Install on an advanced computer touching (or wired to) the monitor:
```
wget https://raw.githubusercontent.com/TensorialRhyme5/Minecraft-CC-Projects/main/space-voyage/startup.lua startup.lua
reboot
```
Tap the screen for a hyperspace boost + next shape. On the computer: Space = boost, Up/Down = speed, Q = quit.

## Ocean Voyage
Underwater visualizer: light rays, kelp, coral, fish schools, glowing jellyfish, a sea turtle, far-off whales and sharks, rising bubbles and marine snow. Made for an 8x6 advanced monitor (works on any size).

```
wget https://raw.githubusercontent.com/TensorialRhyme5/Minecraft-CC-Projects/main/ocean-voyage/startup.lua startup.lua
reboot
```
Tap the screen for a burst of bubbles. Q on the computer = quit.

## Storage Manager
Tracks every storage chest on the wired network (made for 16 Sophisticated Storage iron double chests on a 6x3 monitor).
Search with the on-screen keyboard or by typing on the computer, see where items are, send 1/16/64/all to the pickup barrel,
set low-stock alerts, and dump items into the input chest to have them filed away automatically.

Input chest `minecraft:chest_0`, pickup barrel `minecraft:barrel_0` (change at the top of `storage/storage.lua`).
You can swap the pickup barrel for a placed Sophisticated Backpack: retrieved items go into the backpack, then put any barrel back.

**Recipes:** tap `RECIPES` to search every crafting-table recipe in All the Mons (23,600 recipes from the mod jars plus the
pack's KubeJS changes). Pick one to see the 3x3 grid, what you have and what's missing, choose how many crafts, and
`SEND INGREDIENTS` puts them in the pickup. Tag slots (any planks, any iron ingot...) use whatever you have the most of.
`CAN MAKE` filters to things you can craft right now. From an item's detail page, `SHOW RECIPE` jumps straight there.
The recipe book (`storage/recipes.txt`) is downloaded into memory at startup, so it doesn't use the computer's disk.
To rebuild it after a modpack update, see `storage/tools/`.

**Straight to you (Advanced Peripherals Inventory Manager):** wire an Inventory Manager to the storage network
(it can go anywhere on the network), and put an AP Memory Card bound to you inside. Each player gets their own Inventory Manager + card.
Item pages then get `TO: <player> / BARREL`, and the main screen gets `PUT AWAY` buttons per player (main inventory only - hotbar, armor and offhand stay).

**Auto-crafting (crafty turtle):** put a crafty turtle facing the pickup barrel with a full-block wired modem
touching its back (cabled to the network, right-clicked on). On the turtle:

```
wget https://raw.githubusercontent.com/TensorialRhyme5/Minecraft-CC-Projects/main/storage/crafter_startup.lua startup.lua
reboot
```

Then `CRAFT` on a recipe sends the ingredients to the barrel, the turtle lays out the grid and crafts, and the finished
items land in the barrel (up to 64 crafts per turtle run, big orders run several times).

**Water recipes (transformer turtle):** AE2-style "throw it in water" recipes have no crafting table, so a second turtle
does them: **Redstone Crystal** (Applied Flux: Redstone Block + Fluix Crystal + Glowstone Dust → 2), **Fluix Crystal**,
**Certus Quartz Crystal**, the **budding quartz** upgrades and ExtendedAE's **Entro Crystal / Entro Ingot**.
Any turtle works (no crafting table needed). Put it touching the pickup barrel (in front, on top or beside it), a
full-block wired modem against it, and **one still water source right under it**, walled in on all four sides so
nothing floats off. On the turtle:

```
wget https://raw.githubusercontent.com/TensorialRhyme5/Minecraft-CC-Projects/main/storage/transformer_startup.lua startup.lua
reboot
```

These recipes show up in `RECIPES` marked "(thrown in water)". `CRAFT` sends the ingredients to the barrel, the
turtle drops them in the water, fishes the result out and leaves it in the barrel (up to 64 sets per run). Crafting
chains use it too: anything that needs a Redstone Crystal or Fluix Crystal shows that slot green and makes it as a step.
Lava and explosion transforms (Sky Steel, Entangled Singularity) aren't done.

```
wget https://raw.githubusercontent.com/TensorialRhyme5/Minecraft-CC-Projects/main/storage/startup.lua startup.lua
reboot
```

## Applied Energistics storage (ME Bridge)

With an Advanced Peripherals **ME Bridge** on the wired network, the Storage Manager treats the whole
ME system as one big chest: search, retrieve, crafting, the smelter, remotes and put-away all use AE.

- The ME Bridge only needs a wired modem on the same network (it doesn't have to touch anything).
- New items go into AE first. Unstackable items (tools, armor...) are kept in ordinary chests so the
  drives don't fill up with one-off types.
- Sending to a player and PUT AWAY pass AE items through the pickup barrel (the Inventory Manager
  can't reach into AE itself).
- ORGANIZE never moves anything out of AE.
- Optional **crafting barrel**: give the crafter and transformer turtles their own barrel so ingredients never
  pass through the pickup. Put both turtles against that barrel (wired modem on each), then on the storage computer
  `edit storage_config.txt` and save `{ pickup = "minecraft:barrel_4", craft = "minecraft:barrel_5" }` (your
  names from `peripherals`). Finished items are moved to the pickup when the craft is done.
- No Import Bus on the pickup barrel, or retrieved items get pulled straight back into AE.

## Pocket Remote (`pocket/`)
An advanced pocket computer with a wireless or ender modem. ITEMS tab: search storage (typos OK), send items to you
or the barrel, put your inventory away. MUSIC tab: now playing, controls, jukebox volume, shuffle a playlist.
The storage computer and the jukebox need a wireless/ender modem too.

**Pairing (security):** the storage only answers paired remotes. On the storage screen tap `REMOTES`, pick whose
remote it is, and type the 8-character code on the pocket. Requests are signed with a key made from that code (the
code itself is never sent), so other people's ender modems can't use your storage. Remove a remote on the same page.

```
wget https://raw.githubusercontent.com/TensorialRhyme5/Minecraft-CC-Projects/main/pocket/startup.lua startup.lua
reboot
```

## Pocket extras

- **MUSIC tab:** pair with the jukebox once (CONTROL > PAIRING on the jukebox), then use **SEARCH** to queue any song.
- **CONTROL tab:** WORLD / BASE / **ALERTS** pages. Alerts flash along the bottom of the screen for players joining or leaving,
  low stock, storage at 90% and server lag. Each can be turned on or off on the ALERTS page.
  (No sound: the ender modem takes the pocket's only upgrade slot.)
- The storage keeps a week of history (`storage_history.txt`) and counts the items put away each day (Mountain Time).

## Smelter (furnaces + blast furnaces)

Connect any number of **Furnaces** and **Blast Furnaces** to the storage's wired network (a wired modem on each,
right-click it so it turns red). They're never used as storage.

- When something that can be smelted lands in the input chest, it **waits there** and the storage screen asks:
  **SMELT** / **STORE** (just this batch) or **ALWAYS SMELT** / **ALWAYS STORE** (remember for this item). Remembered choices are listed at the bottom
  of the SMELTER panel (tap X to forget one).
- Blast furnaces are used for things that can go in one (ores, raw metals); regular furnaces take everything else.
- **Iron Furnaces** (any tier) work too and get a bigger share of each batch the faster they are. One with a
  **Blasting augment** counts as a blast furnace; one with a **Smoking augment** is left alone (food only).
- **SMELTING NOW** (SMELTER panel) lists each item with its own **STOP**, which takes just that item back out.
- **EMERGENCY STOP** (SMELTER panel) pulls everything out of the furnaces back into storage and holds it, even across a
  reboot; **RESTORE** puts it all back in. While stopped, new smelting is added to the held list.
- Fuel comes from storage automatically, **coal or charcoal only** (charcoal first). Anything else in a fuel slot
  (like an Iron Furnaces Heater) is left alone.
- **Crafting uses it too:** if a recipe needs something that has to be smelted first (stone for stone bricks, glass for
  panes...), the ingredient shows green and CRAFT smelts it as one of the steps.

## Sophisticated Storage wood types

Sophisticated chests and barrels (and their copper / iron / gold / diamond tiers, and limited barrels) are listed per
wood: "Spruce Chest", "Spruce Iron Chest", "Oak Barrel"... Upgrades keep their wood, so CRAFT on "Spruce Iron Chest"
only ever uses a spruce chest. The storage reads each chest's wood from its in-game name the first time it sees it.

## Trash (droppers over lava)

Droppers facing down into lava, all touching one CC **Redstone Relay**, each with a wired modem on the storage network.
On an item's detail page, **TRASH 1 / 16 / 64 / ALL** then **TAP TO BURN** (within 5 s) sends them in; the relay pulses
until the droppers are empty. Droppers are never used as storage.

## Mining turtles (mining dimension)

Four Mining Ender Turtles quarry the 2x2 chunks just south of the mine base (chunks x -6..-5, z -140..-139, so x -96..-65 and z -2240..-2209),
from the grass (y 252) all the way down to just above bedrock (y -63): first the deepslate band (128-65), then grass/dirt/stone (252-129), then netherrack and end stone (64 to -63). One chunk per turtle. Every turtle flies at its own height so they don't collide, and they
take turns at the chests (the mine computer gives out the turns).

- **Mine computer** (Advanced Computer + wireless modem, monitors, chests on wired modems): install
  `mining/mine_startup.lua` as `startup.lua`. It runs the same storage program as home (titled MINE) plus a
  "Turtles" tab with each turtle's status. Press **R** there to recall them all and **G** to send them back.
  On first boot it finds the drop-off chests and the fuel chest (the wooden chest holding only coal).
- **Updating:** U on the mine computer's Turtles tab looks up the newest version on GitHub, hands it to every turtle
  and restarts the mine computer too - new code is picked up right away (no 5-minute wait).
- **Chunk list / route:** `CONF.chunks` in miner.lua lists every chunk to mine (4 per 2x2: NW, NE, SW, SE): chunks
  1-8 are the first two 2x2s, 9-12 the 2x2 west of the first one (x -128..-97), 13-16 the 2x2 east (x -64..-33),
  17-20 and 21-24 the 2x2s south of those (z -2208..-2177), 25-28 (x -128..-97) and 29-32 (x -64..-33) the
  next ones south of them (z -2176..-2145). `CONF.skip` lists finished chunks that are no longer force-loaded:
  nobody is ever sent back to them. `CONF.loaded` lists every chunk that IS force-loaded (from the FTB Chunks map);
  in the air, every flight (base to chunk, chunk to chunk, back home) is planned as a chain of neighbouring loaded
  chunks and flown from chunk centre to chunk centre, so a turtle never passes through an unloaded chunk.
  To expand: force-load the new chunks plus a 1-chunk-wide path to them, then update `chunks`, `skip` and `loaded`.
- **Turtle numbers / groups:** turtle n works in group (n-1)%4+1, three to a chunk: 1 5 9 on chunk 1, 2 6 10 on chunk 2,
  3 7 11 on chunk 3, 4 8 12 on chunk 4 (13-16 would be a 4th per chunk). The mine computer keeps the plan
  (`mine_plan.txt`) and hands out one 3-block layer at a time, top to bottom, so turtles sharing a chunk never dig the
  same layer; each uses its own corner to go up and down. When a group's chunk is all handed out it helps the chunk of
  the same 2x2 with the most left; only when the whole 2x2 is handed out does everyone move to their chunk
  in the next 2x2 in the list (force-load it first). A layer whose turtle goes quiet
  for 30 minutes is handed to someone else.
- **Turtles:** install `mining/miner_startup.lua` as `startup.lua`, put 16 coal in the turtle, place it on
  **top of the fuel chest**, reboot, and type its number (1-12). It works out which way it faces by itself.
- Junk (stone, cobble, deepslate, tuff, granite, diorite, andesite, dirt, gravel, ...) goes to the copper chests,
  everything else to the iron chests. Storage keeps 1,000 of each junk block; turtles leave extra junk behind.
- Coal: every coal goes into the fuel chest, the turtle fills itself to 2,000 fuel, and half of what it brought
  goes to storage on its next trip (all of it stays in the fuel chest while that chest has under 64).
- Blocks a diamond pickaxe can't break (Allthemodium ore) are skipped and listed in `mine_ores.txt`.
- Never breaks anything in the base chunk (x -96..-81, z -2256..-2241, y 240+). The space above the drop-off and
  fuel chests must be open to the sky.

## Quarry -> home transfers (DimStorage)

Put a **Dimensional Chest** on each storage network (one at the mine, one at home, same frequency, each on a
wired modem). Nothing moves by itself:

- **Home screen:** tap **QUARRY** in the search bar to search the mine's storage, tap an item, then SEND HOME
  1 / 16 / 64 / ALL. Pair once first: on the MINE storage screen tap REMOTES and a name, then tap that code
  into the pad on the home screen.
- **Pocket:** MINE tab, ITEMS, tap an item, **Send HOME**.
- The mine drops the items into its dimensional chest (refilling it as home empties it); the home storage
  treats its dimensional chest as an input and puts everything away. Neither storage ever stores into them.
- The mine computer needs an **ender modem** so home can reach it across dimensions.

## Bamboo farm (bamboo/)

Three **Advanced Crafty Mining Turtles** cut the bamboo field and turn it into **Bamboo Blocks**. Each turtle takes a
strip (1 = west, 2 = middle, 3 = east), flies at its own height, cuts every stalk from the top down and always leaves
the bottom piece so it grows back. Every 9 bamboo are crafted into a block on board and dropped in bamboo chest 1
(chest 2 once 1 is full); the odd few left over are burned as fuel. Fuel comes from the fuel chest (coal/charcoal).

Setup, one turtle at a time:
1. The two bamboo chests must be empty (or hold only bamboo / bamboo blocks); the fuel chest needs coal or charcoal.
2. Put the turtle **on top of the fuel chest**, then on it:
   ```
   wget https://raw.githubusercontent.com/TensorialRhyme5/Minecraft-CC-Projects/main/bamboo/bamboo_startup.lua startup.lua
   reboot
   ```
3. Turn it on (right-click) and type its number (1, 2 or 3). It fuels up, hops over to where the bamboo chests are
   (2 blocks away) to check which way it faces, and goes to work - about a minute. Its first lap also checks a couple
   of blocks around the field, so the exact edges don't need to be perfect. Wait for it to fly off before placing the
   next one. A turtle put back on the fuel chest (or stopped mid-setup) starts over by itself.

The space above the field and the chests must be open (the turtles fly up to 22 blocks above the ground).
Settings (field corners, heights, pause between laps) are in `CONF` at the top of `bamboo.lua`.

**Status screen:** a computer with an advanced monitor (made for 4 wide x 3 tall). Put a full-block wired modem on each
chest, cable them to the computer and right-click every modem so it shows red. Then on the computer:
```
wget https://raw.githubusercontent.com/TensorialRhyme5/Minecraft-CC-Projects/main/bamboo/screen_startup.lua startup.lua
reboot
```
It shows the bamboo blocks in each chest, how full they are, blocks per hour and the fuel left. (The turtles have no
modem - both sides are taken - so the screen watches the chests.)

## XP Farm - Stone Puller (`xp-farm/`)
Waits until a furnace has a full stack of stone, then moves it into a chest. No monitor needed.
The furnace and the chest must **both touch the computer**, or **both** be on wired modems (right-clicked so they show red).
If the furnace has side settings (Iron Furnaces), the side facing the computer or modem has to be set to output.

```
wget https://raw.githubusercontent.com/TensorialRhyme5/Minecraft-CC-Projects/main/xp-farm/startup.lua startup.lua
reboot
```
The item, stack size and check speed are at the top of `stone.lua`.
