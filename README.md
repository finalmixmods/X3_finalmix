# How to play Mega Man X3 Co-op (Final Mix Mod)

This repository contains a patch, not the game. To play, you need your own legally obtained copy of **Mega Man X3 (USA)** for the SNES. No ROMs are provided or linked here.

## 1. Check your ROM

The patch only works on Mega Man X3 (USA), unheadered, 2 MB (2,097,152 bytes):

- CRC32: `FA0FE671`
- SHA-1: `b226f7ec59283b05c1e276e2f433893f45027cac`

If your file is 2,097,664 bytes, it has a 512-byte header. Remove the header first (Rom Patcher JS has a "remove header" option).

## 2. Apply the patch

Download `MMX3_Coop_v0.34.bps` from the [Releases](../../releases) page, then use one of these:

### In your browser (easiest)

1. Open [Rom Patcher JS](https://www.marcrobledo.com/RomPatcher.js/).
2. For **ROM file**, choose your Mega Man X3 ROM. The page shows its CRC32, so you can check step 1 here.
3. For **Patch file**, choose `MMX3_Coop_v0.34.bps`.
4. Click **Apply patch** and save the new file.

### On your computer

1. Download [Flips](https://github.com/Alcaro/Flips) (Windows, Linux; Mac users can use Rom Patcher JS).
2. Open Flips and click **Apply Patch**.
3. Pick `MMX3_Coop_v0.34.bps`, then your ROM.
4. Choose where to save the patched game.

The patched game is 2 MB (2,097,152 bytes) with CRC32 `43B67FAA`. Keep your original ROM. Patching makes a new file and doesn't change the original.

## 3. Pick an emulator

Mega Man X3 uses the Cx4 chip, so use an emulator that supports it:

- **snes9x**
- **bsnes**
- **Mesen**
- **RetroArch**, with the snes9x or bsnes core

For co-op, set up two controllers (or a controller and keyboard) as player 1 and player 2.

**Slowdown with two players?** Running two characters is a lot for the SNES CPU, so busy parts of some stages slow down in co-op. If your emulator has a **CPU overclock** option (Snes9x, bsnes and Mesen do; look in the emulation or hack settings), turn it on and most of the slowdown goes away. In **RetroArch**'s **Snes9x** core the option is called **Reduce Slowdown**.

## 4. Controls

| What | How |
|---|---|
| Play as X or Zero | Pick **X** or **ZERO** after GAME START (also in Boss Rush) |
| Switch between X and Zero | **Select on controller 1** in a stage (the partner switches too). Not in the intro stage or VS mode |
| Player 2 joins | Press **Start on controller 2** during a stage. He's Zero, or X when player 1 is Zero |
| Player 2 leaves | **Select on controller 2** (no life lost) |
| Computer helper | Pause with **Start**, press **L**. Press **L** in the pause menu again to send him away |
| Dr. Cain's lab | In the intro stage's last shaft, before Maoh the Giant, hold **right** against the door at the bottom right. In the lab, hold **left** against the door to leave |
| Auto-charge on/off | **X** on either controller, for that player |
| Zero's black armor (double damage) | **L or R** on Zero's controller, in co-op, VS mode and Boss Rush in BUSTER style. In a Zero game he earns black with his armor parts instead |
| Zero's style | **BUSTER** or **SABER**, after choosing ZERO in the story or Boss Rush. BUSTER fires X's Maverick weapons as shots. SABER uses a saber technique for each one |
| Zero's special weapons (solo) | **L / R** (or the pause menu) to pick one, once he has it. In a SABER Boss Rush he has all eight from the start |
| Zero's saber techniques (SABER style, solo) | A tap of **Y** with a weapon picked: Acid Burst saber throw, Parasitic Bomb cyclone, Triad Thunder rising uppercut, Spinning Blade spinning slash, Ray Splasher triple slash, Gravity Well ground stab, Frost Shield diving stab (in the air), Tornado Fang dashing slash. Only a full charge fires the weapon's charged shot |
| Zero's dash slash and air dash slash (SABER style, solo) | **Y** while dashing or air dashing, with no weapon picked |
| Zero in the Ride Armors | He gets in and out as X does |
| Helmet radar | With the helmet part, in the eight Maverick stages: pause with **Start**, press **Select**, close the pause screen. **Y** ends it |
| Boss Rush, VS mode | On the title menu. **B** goes back a menu. In VS mode you pick the arena and the music after the players |
| Sigma and the Mavericks in VS mode | **X VS SIGMA** (under 1P VS CPU), **2P AS SIGMA** and **2P MAVERICK**. Player 2's buttons are below |
| VS secret: start in the Ride Armor | Press **Select** on the VS MODE screen (a sound plays), then pick **1P VS CPU** |

### Player 2 as Sigma or a Maverick (VS mode)

**Left / Right** turns him. Hold a button to go straight into the next move.

| Who | Controller 2 |
|---|---|
| Sigma | **Y** fireballs, **A** shield throw, **B** jump across the room. In the **SIGMA ROOM** arena, **L or R** turns him into the giant, once a round |
| Sigma's giant form | **Y** missiles, **A** cannon, **B** flies across and slams down |
| Bit | **Y** ring shot, **X** fireballs, **B** dash |
| Byte | **Y** mine, **B** charge |
| Vile in his Ride Armor | **Y** cannon, **A** punch, **B** leap, **X** the other cannon move |
| Vile on foot | **Y** shots, **A** paralyzer, **B** hop, **X** dash |
| Dr. Doppler | **Y** fireballs, **B** charge, **A** shield (it soaks up shots and heals him) |

## Troubleshooting

- **"Checksum mismatch" or the patch won't apply:** your ROM is a different version, such as the Japanese Rockman X3 or a re-release, or it still has a header. The patch only works on the unheadered USA version.
- **Black screen or the game won't start:** your emulator may not support the Cx4 chip. Try one of the emulators listed above.
- **The game slows down with two players:** turn on your emulator's CPU overclock option (see step 3).
- **X can't use his Maverick weapons in co-op:** their graphics share sprite memory with Zero, so X only has the buster while Zero is in. The same goes for Zero's saber techniques while player 2 is in. Player 2 can press Select to leave, and Start to come back.
- **Player 2 can't join:** check that a second controller is set up as player 2 in your emulator's input settings, then press Start on it during a stage, not on a menu.

## For collaborators

The source, build scripts and tests are in [`source/`](source/). See [source/README.md](source/README.md). What changed in each version is in [PATCH_NOTES.md](PATCH_NOTES.md), and how it all works is in [HANDOFF.md](HANDOFF.md).

## Credits

- Zero's saber techniques: from the "Zero (X3, Expanded)" sheet by **hansungkee** (with Justin3009 and Maverick Blue Warrior) on The Spriters Resource. Mega Man X © Capcom.
- Zero's Ride Armor poses: from the same sheet, by **Justin3009**.
- The idea of opening Dr. Cain's lab: **Juan-n4v7w**.

---

Mega Man X3 © CAPCOM CO., LTD. This is a free fan project, not affiliated with or endorsed by Capcom. Support Capcom by buying the official release: Mega Man X3 is included in Mega Man X Legacy Collection.
