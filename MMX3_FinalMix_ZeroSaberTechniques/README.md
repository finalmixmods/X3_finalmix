# Mega Man X3 Co-op Final Mix: Zero's saber techniques

These are the source files for Zero's saber techniques from the Mega Man X3 Co-op Final Mix mod (v0.32), written by FinalMixMods.

## Files
- `ztech.asm`: the move logic. It hooks the ground and air shot, chooses a technique for each weapon, plays the step lists, handles energy cost and landing, and runs the sub-screen weapon handling.
- `ztech_gfx.asm`: the frames and step lists for each move (included by `ztech.asm`).

## Techniques
| Weapon | Technique |
|---|---|
| Triad Thunder | Rising uppercut (ground) |
| Spinning Blade | Spinning slash, rising (ground/air) |
| Frost Shield | Diving stab (air) |
| Tornado Fang | Dashing slash (ground) |
| Acid Burst / Parasitic Bomb / Gravity Well | Elemental slash (ground slash + the weapon's shot) |
| Ray Splasher | Triple slash |

Press Y with a weapon selected to do its technique. Releasing a charged shot still fires the weapon's normal charged shot. Each technique costs 2 units of weapon energy.

## Porting notes
- Assembler: Asar, for the US Mega Man X3 ROM (LoROM).
- The `org` hooks at the top of `ztech.asm` patch the vanilla player code in bank $04 (shot, air shot, air slash).
- The technique code uses free RAM at `$7EF7EA-$7EF7F8`. Check these addresses against the Zero project's RAM use.
- The co-op mod's own state is referenced in a few places: `$B6` (the "is Zero" flag), `!ZStyle` (SABER style), and the sub-screen/rush helpers. Replace or stub these for a single-player Zero hack. If the assembler stops on an undefined label, that's one of these.
- The header comment in `ztech.asm` lists the player-block offsets the code relies on.

## Credit
Please credit FinalMixMods (Mega Man X3 Co-op Final Mix) if you use or port this.
