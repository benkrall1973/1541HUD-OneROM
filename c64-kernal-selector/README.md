# C64 OneROM KERNAL selector

This package contains the MIT-licensed C64 OneROM menu bootloader source and its 8 KiB compiled KERNAL image. It is an independent source/tool contribution; it does not include Commodore or third-party DOS ROM payloads.

The selector can list KERNAL images stored in OneROM, save the chosen slot, and boot it. Hold Commodore (C=), Run/Stop, or Q during startup to open the menu. The exact menu behavior also depends on the OneROM firmware, plugins, and composition configuration.

## Build the bootloader

Requires cc65 and GNU Make. From `source/`:

```sh
make
make TARGET=c64c
```

The default target creates an 8 KiB C64 KERNAL image. `TARGET=c64c` creates a 16 KiB C64C combined image. Build objects are kept under `source/build/`.

The included `c64_bootloader.bin` is 8 KiB with SHA-256 `D379079AED4AB1D4AE26C86C50572FDE06FF54B60F44CD1F2149BC3C7418DE9C`. It is a bootloader component, not a complete OneROM firmware image and not something to flash directly to OneROM. Build a complete board image with the OneROM CLI and a config containing your own legally sourced KERNAL, BASIC, and character ROM files.

## C64 Fire-24-F build notes

For a Fire-24-F KERNAL-socket configuration, the board image needs a menu bootloader slot plus compatible KERNAL/BASIC/character chip sets. The tested setup used the KERNAL as primary, BASIC on X1, and character ROM on X2. Confirm the wiring and chip type against the hardware documentation for your board.

Set the address monitor minimum CS-active time explicitly when building this configuration:

```powershell
onerom.exe firmware build --config <YOUR-CONFIG.json> --board fire-24-f --version 0.8.1 --output <OUTPUT.bin> --plugin system/usb,version=0.3.3 --plugin user/host-control,version=0.1.7 --addr-mon-min-cs-act-ns 140 --logging false
```

The `140` ns value is a CLI option and may not be represented in the JSON. Inspect the built image and its slot labels, then verify the complete image and readback for the exact board. Never treat a successful compile as hardware validation.

## ROM payloads and sharing

Use ROMs you are licensed to use and follow their own redistribution terms. The public ROM catalog already documents stock, SpeedDOS+, and DolphinDOS assets and their provenance limits. The private Fire-24-F image contains user-supplied licensed or derived ROMs and is not included here. In particular, JiffyDOS, S-JiffyDOS, PiffyDOS, JaffyDOS, and DolffyDOS binaries are excluded. The public repository contains preparation notes and, where appropriate, source/patch material that still requires the user's own licensed input.

The menu bootloader source and compiled bootloader are covered by the adjacent MIT license. That license does not apply to ROM payloads or OneROM firmware/plugins.
