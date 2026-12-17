# Public C64 Fire-24-F menu image — OneROM v0.8.2

This image carries the public C64 KERNAL menu onto OneROM firmware v0.8.2. It contains only ROM assets already present in the public repository and has no JiffyDOS or S-JiffyDOS payloads.

## Image and composition

- Image: `releases/onerom-C64-Fire-24-F-public-dos-menu-v0.8.2.bin`
- Target: Fire-24-F in the C64 KERNAL socket
- OneROM firmware: 0.8.2
- System USB plugin: 0.3.5
- Host-Control plugin: 0.1.8
- Address-monitor minimum CS-active time: 140 ns
- Size: 229,376 bytes
- SHA-256: `1C28958A96E8A4E00094A0866CBEA34ED5D65A468302A5ED451B56C3FBDEFBF3`

Slot order:

0. C64 selector bootloader
1. Original stock C64 KERNAL
2. DolphinDOS 2.0 C64 KERNAL
3. SpeedDOS+ 2.7 C64 KERNAL

The stock BASIC and character ROMs remain in the C64 motherboard sockets. The image was built and inspected with the OneROM CLI; it has not been separately flashed or hardware-tested. The private v0.8.2 full-ROM image was hardware-tested, including JiffyDOS selection and cold boot, and remains in the private ROM repository.

## Compatibility warning

If you use the optional Ultimate 1541 cartridge with the OneROM C64 Bootloader, leave the cartridge’s alternate KERNAL setting disabled. If you configure an alternate KERNAL on the cartridge, holding the Commodore (C=) key during startup boots the C64 with that KERNAL instead of opening the OneROM menu.

## Rebuild

From the repository root, run:

```powershell
& "./tools/maintenance/Build-C64-Public-Menu-V0.8.2.ps1"
```

The script uses the public, checksummed ROM inputs in `roms/`, `c64-kernal-selector/`, OneROM firmware 0.8.2, USB 0.3.5, and Host-Control 0.1.8. It writes the image to `releases/` and inspects the resulting slots. The build manifest records the expected size and SHA-256.
