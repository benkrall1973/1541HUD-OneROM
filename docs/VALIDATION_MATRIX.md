# Validation matrix and support boundary

This table distinguishes what this repository documents as verified from what
remains a builder responsibility. "Verified" means tested in the documented Fire-24G / 1541 installation. The
owner identifies the tested drive's PCB as No. 1540050 Rev C (W-1894HB). This
report covers that tested unit only; other drive-board revisions, cables, ROM
sets and modifications require their own qualification.

| Area | Status | Boundary |
| --- | --- | --- |
| Fire-24G UB3 Control role | Verified configuration | Use documented long-board wiring and reset resistor. For Apply Only restoration after drive-only power cycle, block USB VBUS +5 V while passing data and ground, or power-cycle UB3. |
| Exact public stock two-ROM Control image | Drive test passed with stated scope | User confirmed DOS boot, game load, saved IEC/ROM settings, write protection, reset, and Monitor/Control operation; full USB disconnect/reconnect persistence was not reported. See STOCK_CONTROL_DRIVE_TEST_2026-11-10.md. Earlier image's 47 loose-board checks remain recorded separately. |
| Public two-ROM V53 Apply Only candidate (USB 0.8.1.17) | V53 Apply Only behavior user-verified on drive; normalized public binary not reflashed after diagnostic-string-only cleanup | User confirmed live IEC address change with the DOS ROM still working and no 1541 power cycle required. The public candidate uses stock ROM pages and Host-Control 0.8.1.5 with USB plugin .17, which implements `ROMIEC_NOW`. Its binary was not rebuilt for the later source-only `MAX=9` diagnostic correction and may still show `MAX=11`; both images accept only IEC 8/9. Keep the tested .16 image as the V51 baseline. See STOCK_CONTROL_APPLY_ONLY_CANDIDATE_2026-11-10.md. |
| Windows CLI 0.6.0-hud1 | Loose-board exercised | Discovery, flash backup/read, programming with verification, inspection and USB-powered reboot passed on the tested Windows host. |
| Fire-24G UB4 passive Monitor role | Verified configuration | Passive capture only; UB4 does not serve ROM or control write protect. |
| IEC device 8/9 | Verified configuration | SEL_A wiring required. Apply+Save was tested with USB-powered OneROM. Apply Only changes runtime SEL_A without NV2 writes; drive-only power cycle does not restore saved address if USB VBUS keeps UB3 powered. |
| Active-low reset | Verified configuration | SEL_B through 1 kOhm to C46-positive/CR7-anode reset node. |
| Write-protect sense/override | Verified configuration | Optional circuit; transistor and divider are mandatory where described. |
| 1541HUD V0.8.0.58 Windows operation | Owner-confirmed app and OneROM control test; drive integration pending | The owner confirmed the packaged x64 EXE starts, its menus are navigable, and ROM/IEC changes return applied/saved feedback on a loose Fire-24G OneROM. Drive-mounted behavior and media operations on this exact EXE remain untested. Assign roles by USB serial; close HUD before flashing. |
| UB4 telemetry | Verified configuration | Requires all four documented passive capture wires. |
| Standard two-page C/E layouts | Supported build path | Builder supplies lawful 8 KiB ROM pages and matching socket wiring. |
| Three-page C/A/E layout | Supported build path | Requires documented 74LS138 decode wiring and builder-supplied pages. |
| SpeedDOS+ layout | ROM pages included; profile drive-tested in the stated r21 setup | The public `roms/speeddos-plus/` folder includes the source images, C/A/E-ready drive pages, and matching C64 KERNAL. The parallel fast path requires the matching KERNAL and cable. See `roms/ASSETS.md` for provenance and redistribution limits; inclusion does not establish third-party permission. |
| DolphinDOS 2.0 layout | ROM pages included; profile drive-tested in the stated r21 setup | The public `roms/dolphindos-2/` folder includes drive pages, a C64 KERNAL, and a separate reference image. The parallel fast path requires the matching KERNAL, cable, and compatible drive-side RAM. See `roms/ASSETS.md` for provenance and redistribution limits; inclusion does not establish third-party permission. |
| JiffyDOS layout | Builder-supplied/private | JiffyDOS drive ROMs and C64 KERNALs are commercial and are not included in the public repository. Builders supply inputs they are licensed to use; fast serial requires the matching C64 KERNAL. |
| C64 OneROM configurator R20 V1.4.34 | V1.4.33 behavior owner-tested; V1.4.34 is a title/version-only update | Typed temporary IEC address input (4–30), temporary apply, saved boot address (8–11), save/readback verification, service exit/query handling, and IEC screen feedback were reported working on V1.4.33. V1.4.34 updates the startup label to OneROM v0.8.2 without changing behavior. Build wrapper reproduces the tracked PRG byte-for-byte. See [test record](C64_CONFIGURATOR_R20_V1.4.33_TEST.md). |
| C64 Fire-24-F private menu image v0.8.2 | Flashed; owner reports JiffyDOS loads from the menu and works after a cold boot | The full private image has nine slots and uses OneROM v0.8.2, USB 0.3.5, Host-Control 0.1.8, and 140 ns address monitoring. The separate public image contains Original, DolphinDOS 2.0, and SpeedDOS+ 2.7 only, with no JiffyDOS or S-JiffyDOS; it was built and CLI-inspected but not separately hardware-tested. See [public image notes](C64_PUBLIC_MENU_V0.8.2.md). |
| S-JiffyDOS 1541 | Documentation and project-authored bootstrap source included; generated ROM excluded | The private build was user-tested in the drive. Public users need their own licensed JiffyDOS inputs and must follow the RAMBoard shadow-memory warning. No public generated S-JiffyDOS image or complete recipe is included. |
| Other 1541 board revisions | Not qualified | Require independent electrical review and acceptance testing. |

## Build evidence

The repository contains the pinned source, project overlays, documented build
wrappers, and release-image hashes. The qualified source-build route is
WSL2/Linux. A derivative maintainer must record their own clean-host toolchain
and build result before presenting a derivative as reproducible.

