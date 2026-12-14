# R21 Basic v0.8.2 UB3 hardware test — 2026-12-13

The public no-JiffyDOS R21 Basic image was flashed to a Fire-24G UB3 Control
board. The project owner tested the image and confirmed it is working.

## Image identity

- File: `onerom-ub3-control-fire24g-r21-basic-no-jiffydos-v0.8.2.4.bin`
- OneROM core: v0.8.2
- 1541HUD USB plugin: 0.8.2.4
- Host-Control plugin: 0.8.2.4
- Size: 917,504 bytes
- SHA-256: `0EC4CB83F382310D41582A2B5FA433C4647CBF3F0602584D3BF3AB43D56023D8`
- Default profile: DOS 2.6 Original
- Default IEC address: 8
- ROM profiles: DOS 2.6 Original, DOS 2.6 1541-II, SpeedDOS, DolphinDOS 2.0
- JiffyDOS and S-JiffyDOS: not included

The owner confirmed the image works on the drive. Individual profile-by-profile
results and a detailed test procedure were not recorded for this test, so this
record does not claim additional specific checks.

The profile layout uses the C/A/E three-page arrangement and requires the
documented 74LS138 decoder wiring. See the
[Fire-24G wiring guide](FIRE24G-VERIFIED-WIRING.md) and the
[composition file](../releases/r21-basic-no-jiffydos-v0.8.2-compose.json).
