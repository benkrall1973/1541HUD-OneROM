# UB4 passive Monitor

The UB4 Monitor passively captures 1541 activity for 1541HUD. It does not
serve ROMs, reset the drive, or control write protection. Keep its image,
plugins, and wiring separate from UB3 Control.

## v8.2 image and flash record

- Core firmware: **0.8.2** (passive UB4 overlay)
- Monitor user plugin: **0.8.1.32**
- Monitor USB system plugin: **0.8.2.1**, rebuilt for v0.8.2 picobootx
- Image: `releases/v8.2/candidates/onerom-1541HUD-Monitor-UB4-fire-24-g-v0.8.2.bin`
- Size: 229,376 bytes; SHA-256: `cbdb29fbe26a288920a89e6cb31bb5fdf0320948bdb4d04ce6474061b8a9a648`
- Flashed to the UB4 Monitor, Fire-24G serial `77920CCCA13D0FC9`, on 2026-12-13. Flash verification passed.
- Post-flash inspection: OneROM v0.8.2 Running; Monitor USB 0.8.2.1; Monitor user plugin 0.8.1.32; slot 0 in standby.
- Owner reports the Monitor is providing all expected feedback on 2026-12-13.
- Specific LED-persistence and power-cycle outcomes were not separately recorded.

## Build and wire

From the repository root in WSL/Linux, build a fresh candidate with the
[Monitor v8.2 build wrapper](Build-Monitor-Fire24G-V0.8.2.sh). It applies the
passive core overlay and composes both plugins with the checked-in Monitor
inputs. A new build is a candidate until flashed and checked on hardware.

Use the [UB4 wiring table](../docs/FIRE24G-VERIFIED-WIRING.md#ub4-monitor-connections)
and [build/install guide](../docs/FIRE24G_V81_BUILD_AND_INSTALL.md). UB4 needs
all four passive capture wires. It has no write-protect wiring or authority.
