# C64 OneROM KERNAL selector

This package contains the MIT-licensed C64 OneROM menu bootloader source, its 8 KiB compiled KERNAL image, and a complete public Fire-24-F menu build. The firmware image includes only the public Original, DolphinDOS 2.0, and SpeedDOS+ 2.7 KERNAL choices.

The selector can list KERNAL images stored in OneROM, save the chosen slot, and boot it. Hold Commodore (C=), Run/Stop, or Q during startup to open the menu. The exact menu behavior also depends on the OneROM firmware, plugins, and composition configuration.

> **Ultimate 1541 compatibility** — If you use the optional Ultimate 1541 cartridge with the OneROM C64 Bootloader, leave the cartridge’s alternate KERNAL setting disabled. If you configure an alternate KERNAL on the cartridge, holding the Commodore (C=) key during startup boots the C64 with that KERNAL instead of opening the OneROM menu. See the [public menu compatibility notes](../docs/C64_PUBLIC_MENU_V0.8.2.md#compatibility-warning).

## Build the bootloader

Requires cc65 and GNU Make. From `source/`:

```sh
make
make TARGET=c64c
```

The default target creates an 8 KiB C64 KERNAL image. `TARGET=c64c` creates a 16 KiB C64C combined image. Build objects are kept under `source/build/`.

The included `c64_bootloader.bin` is 8 KiB with SHA-256 `D379079AED4AB1D4AE26C86C50572FDE06FF54B60F44CD1F2149BC3C7418DE9C`. It is a bootloader component, not something to flash directly to OneROM. The public repository also provides a complete Fire-24-F menu image built from the public KERNAL assets; see [the image build and download notes](../docs/C64_PUBLIC_MENU_V0.8.2.md).

## C64 Fire-24-F build notes

For the public Fire-24-F KERNAL-socket menu, OneROM serves the KERNAL slots; the C64 motherboard continues to serve its stock BASIC and character ROMs. Confirm the wiring and chip type against the hardware documentation for your board.

Set the address monitor minimum CS-active time explicitly when building this configuration:

```powershell
onerom.exe firmware build --config roms/configs/C64-Fire24F-Public-DOS-Menu-v0.8.2.json --board fire-24-f --version 0.8.2 --output releases/onerom-C64-Fire-24-F-public-dos-menu-v0.8.2.bin --plugin system/usb,version=0.3.5 --plugin user/host-control,version=0.1.8 --addr-mon-min-cs-act-ns 140 --logging false
```

For a reproducible public build, run `tools/maintenance/Build-C64-Public-Menu-V0.8.2.ps1` from the repository root. It builds and inspects the checked-in public composition.

The `140` ns value is a CLI option and may not be represented in the JSON. Inspect the built image and its slot labels, then verify the complete image and readback for the exact board. Never treat a successful compile as hardware validation.

### Field observations

In one C64 Fire-24-F setup running OneROM 0.8.1, the same menu image and ROM configuration were tested with address-monitor minimum CS-active-time values of 80 ns, 160 ns, and 180 ns. The USB 0.3.3 and Host Control 0.1.7 plugins were present for each. Earlier tests also used 40 ns and 140 ns, but those results were not recorded in enough detail for direct comparison.

- At 80 ns, a ROM started from the menu, but the saved selection showed a white screen on cold boot.
- At 180 ns, the selected ROM did not start immediately from the menu, but the saved selection booted after a power cycle.
- At 160 ns, multiple selections worked, including repeated successful cold boots. One menu handoff failed once, then the saved selection booted after a power cycle and a later menu attempt succeeded. In a later trial, a selection launched from the menu but failed on the first cold boot; the second cold boot succeeded.

These are limited observations from one host, not a controlled compatibility result. They suggest recording immediate menu handoff and persisted cold-boot behavior separately; success in one path does not guarantee success in the other. In this setup, an occasional failed first launch was acceptable when power cycling reliably booted the saved selection. No cause for the intermittent failures was established.

In the current 160 ns test round, the user reports that only one ROM has shown intermittent problems so far, and that they do not plan to use that ROM. Other tested selections have worked. This is a limited, setup-specific report rather than a general reliability guarantee.

The same C64 also showed a white screen with its original ROMs installed when an IEC cable remained attached to the C64 while the Ultimate1541 at the other end was disconnected. Removing the cable allowed startup. Treat this as a setup-specific troubleshooting observation, not evidence of a OneROM or CPU fault.

After the Ultimate1541 was removed from the C64, the selector menu was also reported to appear on every power cycle without C= held; the behavior later stopped, with no image change reported in between. The cable state and number of cycles were not recorded, so the cause is unknown. This does not indicate that the tested image intentionally forces the menu.

## ROM payloads and sharing

Use ROMs you are licensed to use and follow their own redistribution terms. The public Fire-24-F menu contains the stock Original, SpeedDOS+ 2.7, and DolphinDOS 2.0 C64 KERNALs from the public ROM catalog. JiffyDOS and S-JiffyDOS are excluded from the public image. The separate private full-menu image also contains PiffyDOS, JaffyDOS, and DolffyDOS and remains in the private ROM repository.

The menu bootloader source and compiled bootloader are covered by the adjacent MIT license. That license does not apply to ROM payloads or OneROM firmware/plugins.
