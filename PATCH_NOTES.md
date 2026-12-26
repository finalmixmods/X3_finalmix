# Mega Man X3 Co-op (Final Mix Mod): Patch Notes

**Current release: v0.34** (`MMX3_Coop_v0.34.bps`, for Mega Man X3 (USA), CRC32 `FA0FE671`; the patched game's CRC32 is `43B67FAA`). v0.34 opens Dr. Cain's lab and fixes bugs in co-op, Boss Rush and VS mode, on top of v0.33 (`3AEE458F`). The changes of each version are listed below, newest at the top.

## v0.34

- **New: Dr. Cain's lab can be visited** in the intro stage. There's a door at the bottom right of the last shaft, before Maoh the Giant. Hold right against it to go in, and left against the lab's door to leave. No life or health is lost. It works as X or Zero, alone or in co-op. *(Suggested by Juan-n4v7w.)*
- **Fixed: Zero stuck in the floor** after losing a life in that shaft (playing as Zero).

**Co-op, Boss Rush and VS mode** (found by checking X3 for the bugs the full sweep of the X2 mod turned up)

- **Fixed: Boss Rush could lock up** when Blizzard Buffalo or Crush Crawfish was beaten while holding player 1. The next boss's intro never finished.
- **Fixed: falling through the floor** when the other player picked up a big energy capsule, or as a boss exploded. It could leave X stuck in the ground for good, or dead.
- **Fixed: X pushed into the floor and stuck** when Zero fell down a deep gap below him.
- **Fixed: Zero frozen after picking up energy** if X walked past while his health filled up.
- **Fixed: Blizzard Buffalo and Crush Crawfish letting go of the wrong player.** The one they held could hang in the air for minutes. Struggling free now works for whoever is held, and Crawfish's claw no longer pulls the other player in.
- **Fixed: Zero shut inside a boss door** as the fight started, mostly the computer Zero.
- **Fixed: Zero stuck inside walls** for about 4 seconds. He's back next to X in a fraction of a second.
- **Fixed: Zero frozen for a few seconds** as Kaiser Sigma's fight started.
- **Changed: Bit's rings in VS mode** (player 2 as Bit). A ring freezes the other player for 2 seconds at most, and the next one can't catch him for a second and a half. Before, rings could keep him frozen for most of a fight.

**Known issues**

- X only has the X-Buster while Zero is in the game (co-op or the computer Zero): the special weapons' graphics share sprite memory with Zero. Player 2 can press Select to leave, and Start to rejoin, when you need a weapon.
- Zero's saber techniques only work while player 2 is out, for the same reason.
- Busy rooms slow down with two players, most of all the Doppler stages' bosses. An emulator's CPU overclock option takes most of it away.
- Not tested on a real cartridge.

## v0.33

- **New: Zero's dash slash and air dash slash (SABER style, no weapon picked):** Y while dashing, or air dashing (with the leg part), slashes low as he goes on forward, at his height in the air (the dashing slash's frames). 3 damage a hit (4 to mid-stage bosses, 3 to bosses, 2 in the story), once an enemy per slash. Solo only, like the saber techniques: in co-op Y is the buster.
- **New: Zero's own Ride Armor sprites:** the five Ride Armor poses from the "Zero (X3, Expanded)" sheet (by Justin3009), in place of his running frame cut down to head and shoulders. They follow the armor as X's do (standing and walking, the punch, the turn), and he sits in the middle of the cockpit, where X sits.
- **Tried and left out: A 3-hit combo and a spin slash for Zero** (SABER style, no weapon picked: Y, Y, Y on the ground; Y in the air), after the X2 mod's. They worked alone, but in co-op the slashes' graphics went past what the game can send to the screen each frame along with X's, and Zero's sprite scrambled. Left out until that's solved; their moves are still in the source. The dash slash above comes from the combo's third slash.
- **Changed: Mid-stage bosses no longer go down in a slash or two from Zero's saber.** It does at most 6 to them, once a swing (it did 24-30, several times a swing); his saber moves hit them at most once every 10 frames. X's saber is unchanged.
- **Changed: Zero's Frost Shield colors are ice blue** (they were nearly Tornado Fang's teal).
- **Changed: SABER style: Y in an air dash does the picked weapon's air technique** (Parasitic Bomb, Spinning Blade, Frost Shield, Tornado Fang), as in a jump. It did nothing before.
- **Fixed:** Getting into a Ride Armor as Zero: Y on the armor menu fired his buster, and left/right walked him off the platform. He now waits on the platform as X does.
- **Fixed:** Zero in a Ride Armor: only his head and shoulders showed above the armor as it crouched to take him in or let him out; his rider sprite now stays in the cockpit and moves with it. The stiff strand of hair is gone.

## v0.32

- **New: Sigma in VS mode:** X VS SIGMA (the CPU's Sigma) and 2P AS SIGMA (player 2 plays him), with the giant form in the new SIGMA ROOM arena (player 2 presses L or R).
- **New: 2P MAVERICK:** player 2 plays Bit, Byte, Vile (Ride Armor, then on foot) or Dr. Doppler with their own moves.
- **New: Zero's style, BUSTER or SABER**, in the game and Boss Rush played as Zero. SABER gives him a saber technique for each of X's weapons (8 damage, 12 on a weakness). In a SABER Boss Rush he has all eight weapons from the start, on the pause screen too.
- **New: The helmet's radar any time** in the Maverick stages: pause, press Select, close the pause screen.
- **New: Boss Rush as Zero:** player 2 joins as X with Start on controller 2.
- **New: VS secret:** the K Ride Armor's charged drill now does damage. **PASS WORD:** A lowers a number.
- **Fixed:** Kaiser Sigma was brown instead of red (VS and the end of Boss Rush).
- **Fixed:** Start no longer opens the pause screen during a 2P MAVERICK round, as in the other VS modes.
- **Fixed:** The ending played as Zero: X comes to save Zero, standing on the floor, and X (not a second Zero) stands and runs with Zero after the lab blows up and in the credits.
- **Fixed:** Boss Rush: after the pause screen, the Maverick you're fighting no longer shows scrambled for a moment.
- **Fixed:** The credits show SIGMA, SIGMA VIRUS, MEGAMAN X and AND YOU again near the end, not the VS mode round messages (since 0.31).

## v0.31.7

- **Fixed: The L button (weapon switch left) stopped working once you played a stage.** The Select swap's timer sat in the byte where the game keeps the L button's setting and ran it down to 0 at the start of every GAME START / PASS WORD stage, so L did nothing (no weapon switch to the left; no black-armor toggle on L in VS mode and Boss Rush) until a reset. The timer has its own RAM now. A save state from an earlier version keeps the wiped setting until you reset.

## v0.31.6

- **Changed: Smoother Boss Rush.** No charge sparkles around X and Zero while they charge, and no body-armor shield in front of X after a hit (armored and gold X), like in VS mode. Charged shots and the saber work the same. Without the shield, X's body armor no longer takes a point off the next hit in Boss Rush.

## v0.31.5

- **New: Swap on walls.** Select also works while sliding down a wall or kicking off it, and player 2 may be on a wall too.
- **New: Swap in Boss Rush.** Select on controller 1 swaps X and Zero in every Boss Rush stage, and player 2 swaps along. X keeps his armor in an X rush and is plain X in a Zero rush. Both come in on the buster: X always comes back on his X-Buster (gold X too).
- **Fixed: Swapping is clean:** both players disappear for 4 frames and come back as the new characters, instead of a frame or two of the new character in the old one's graphics.

## v0.31.4

- **New: Player 2 can join a Zero rush as X.** In Boss Rush as Zero, Start on controller 2 brings in plain X (no armor parts) with his own health bar. He drops out and rejoins as in co-op.

## v0.31.3

- **Fixed: Black Zero's double damage carried over to the K Ride Armor in VS mode.** The armor's punch and drill now take 4 and 6 for anyone; black Zero still does double damage on foot.

## v0.31.2

- **Fixed: The K Ride Armor's charged drill did no damage in VS mode.** The needles came out but the other fighter took nothing. The drill now takes 6 (the punch takes 4), in X VS ZERO, ZERO VS X and YOU VS BOTH.

## v0.31.1

- **Fixed: Garbled graphics on Mednafen (SNES Faust) and the Polymega.** Once player 2 joined, Zero, X and player 2's health bar came out in scrambled pieces. The mod now tells the Cx4 chip the right amount of sprite memory its health bars take (boss bars and VS mode's extra bars included). Emulators like Snes9x weren't affected, and the game plays the same there.

## v0.31

- **New: Swap X and Zero at any time.** Press Select (controller 1) in a stage to switch characters where you stand. Your partner (player 2 or the computer Zero) switches too, and health goes with the character. X keeps his armor; Zero gets a step darker per armor part. Works in the eight Maverick stages and the Doppler stages, from a plain state (standing, walking, jumping, falling, dashing). Not in the intro stage, VS mode or Boss Rush.
- **New: Zero rides the Ride Armors.** In the story, Zero can use the Ride Armor platforms: Chimera, Kangaroo, Hawk and Frog. Getting in and out works as for X, with his head, hair and shoulders showing over the cockpit.
- **New: VS secret: the K Ride Armor.** On the VS MODE screen, press Select (a sound plays), then pick 1P VS CPU. Every round you start in the Kangaroo Ride Armor: X VS ZERO, ZERO VS X and YOU VS BOTH. Every round opens with dialogue, the armor's health shows on your bar, and when it breaks down you fight on foot.
- **Fixed:** Zero turned left when he swung the saber after a full charge, whichever way he was facing.
- **Fixed:** ZERO VS X in Buffalo's arena (and the other wide arenas): the camera started in the middle of the room instead of on your side.
- **Fixed:** A stray tile next to Zero in a Ride Armor.
- **Fixed:** YOU VS BOTH: the CPU X's small shots were often invisible and his sparks garbled.
- **Speed:** Two-player speed is the same as v0.30 (within 1%).

## v0.30

- **New: Zero story mode.** After GAME START (or PASS WORD), pick X or ZERO and play the whole story as Zero. The roles are swapped in the scenes, armor capsules work for him (each part darkens his armor, all four make him black), he gets the special weapons (L/R to switch), and player 2 or the computer helper joins as X.
- **New: VS mode arenas and music.** After picking the players, choose an ARENA (the Doppler Lab, any of the eight Mavericks' rooms, the wide FACTORY against the CPU, or RANDOM) and the MUSIC (STAGE, BOSS BATTLE, SIGMA or INTRO STAGE).
- **New: Zero's saber is buffed and faster.** After a full charge's two shots, the saber comes out about a third of a second sooner. In VS mode it hits harder (slash 8, wave 5).
- **New: Shorter flinch** when hit, in every mode, so you're not stuck in the hurt pose as long.
- **New: Title menus:** "FINAL MIX MOD" on the title screen, B goes back a menu, headings in yellow, and clearer VS CPU choices (X VS ZERO, ZERO VS X, YOU VS BOTH).
- **New: YOU VS BOTH runs smoother:** fewer sparkles and lighter CPU shooting cut slowdown from about 16% to about 4.5% of frames.
- **Fixed:** Player 1's "Z" icon breaking in YOU VS BOTH when you play Zero.
- **Fixed:** Zero's colors in Volt Catfish's room in VS mode.

## v0.29

- **New: The computer Zero follows X down ledges,** even when the way down is behind him, instead of waiting on top until the catch-up warps him.

## v0.28

- **New: Black armor for your Zero in VS mode:** press L or R to switch, for double damage.
- **New: The computer Zero climbs ladders,** following X up and down.
