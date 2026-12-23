# 1541HUD: More control over a real Commodore 1541

Built around low-cost OneROM Fire-24G boards, 1541HUD adds drive ROM selection,
configuration, and optional live monitoring to original Commodore 1541
hardware. Your 1541 keeps its original CPU: OneROM supplies the drive firmware,
and the 1541's processor runs it. Keep multiple compatible drive ROMs available
and select one without swapping ROM chips.

Choose the active drive ROM and set the IEC device address from the Windows
HUD. You can also do both from the C64 with the **C64 OneROM Configurator**
(1541 OneROM Selector). It reads the ROM catalog already installed on OneROM
and selects a profile and address; it does not create or install ROM images.
The Windows HUD also provides drive reset and, with the required external
circuit, optional write-protect control.

Faster DOS options need matching support on the C64. JiffyDOS needs its
matching C64 KERNAL for fast serial transfers. DolphinDOS needs its C64-side
software, a parallel cable, and compatible drive-side RAM for its parallel fast
path. Selecting the drive ROM alone does not provide the full speed increase.
Switch back to Commodore DOS when you want a different setup or a comparison.

Add the optional **UB4 Monitor** to see motor and SYNC activity, RPM, disk
density, head movement, track position, and write-protect state. Log and filter
activity to watch a load or look for clues when a disk behaves unexpectedly.
An optional Raspberry Pi touchscreen setup can show the 1541HUD activity
display beside the drive. It has been used successfully, though its setup and
update notes may be less current than the Windows HUD documentation.
Start with ROM selection and configuration, then add monitoring if you want it.
Project-authored software and documentation are open source; compatible ROM
payloads can have separate licensing terms.


> **USB power and saved IEC address:** USB host +5 V at the Fire-24G USB port
> is a normal way to power UB3; that voltage alone is not a fault or a hazard
> to the 1541. It can, however, keep UB3 powered while the drive is switched
> off. After **Apply Only**, a 1541-only power cycle therefore may leave the
> temporary IEC address in effect instead of reloading the saved address. To
> reload the saved address while keeping USB data connected, either power-cycle
> UB3 too, or use a data cable/adapter that passes D+/D− and ground but blocks
> host VBUS (+5 V). **Apply and Save** stores the address in NV2 and performs a
> controlled OneROM reboot. This is a power-state behavior, not a requirement
> to remove USB power during normal use.

## What 1541HUD does

### Monitor the drive

With a correctly wired **UB4 Monitor**, 1541HUD can display and log activity
captured from the drive while it runs:

- **Motor and rotation:** motor state and measured RPM, with RPM derived from
  physical SYNC edges over complete revolutions.
- **Head position:** stepper phase and half-track movement, with the DOS track
  state used as the home reference.
- **Disk format activity:** the drive's selected density zone (D0–D3), plus
  checksum-validated disk-header activity when it is observed.
- **Drive state:** SYNC activity and the write-protect state reported through
  DOS RAM telemetry.
- **Activity log:** review the events received by the HUD. Log filters control
  which events are shown; they do not disable Monitor capture.

The Monitor is **passive telemetry**. UB4 does not serve drive ROMs, reset the
drive, drive the write-protect circuit, or issue commands on the 1541 bus. Its
telemetry requires the four UB4 capture connections documented in the
[wiring guide](docs/FIRE24G-VERIFIED-WIRING.md#ub4-monitor-connections). It is
not a general-purpose disk analyzer and should not be read as a guarantee that
every disk operation or header was captured.

### Control the drive

The **UB3 Control** board provides the drive-facing functions in 1541HUD:

- **Select a drive ROM profile.** The HUD presents the profile names defined
  by the installed ROM image. The image determines their order; hidden profile
  labels stay hidden without changing the underlying slot selection.
- **Set the IEC device address.** On the documented Fire-24G wiring, the
  supported choices are device 8 and 9. **Apply Only** changes the live
  address without saving it; **Apply and Save** stores the setting for later
  startup. Apply Only requires Control USB plugin 0.8.1.17 or newer.
- **Reset the drive.** HUD confirms the action before pulsing the wired active-
  low reset line. Reset does not change the ROM, IEC address, or write-protect
  settings.
- **Manage optional write protection.** If the documented transistor and
  sense circuit is installed, HUD can show write-protect status and request a
  writable override or restore normal protection. HUD verifies the requested
  state before updating the card.
- **Configure board LEDs.** Control and Monitor LED policies are managed
  separately; supported boards can use automatic behavior or turn their
  indicator lights off. Policies are saved on the corresponding OneROM board.
- **Assign board roles.** HUD associates Control and optional Monitor roles
  with USB serial identities, rather than relying on COM port numbers that can
  change after reconnecting.

The HUD also provides connection/status feedback for the selected boards and
surfaces unavailable or unsupported controls when the connected firmware does
not provide them. The exact actions shown depend on the board, installed
firmware, and optional wiring. See [1541HUD setup and compatibility](1541hud/README.md)
for version requirements and connection details.

### How the parts fit together

| Part | Role | What it does |
| --- | --- | --- |
| **UB3 Control** | Drive control and ROM serving | Serves the selected drive ROM, handles configured IEC address and reset functions, and supports optional write-protect control. |
| **UB4 Monitor** | Passive capture | Samples documented drive signals and reports telemetry to the HUD; it does not control the drive. |
| **1541HUD for Windows** | Dashboard | Displays Monitor data and sends supported settings/actions to the assigned Control or Monitor board over USB. |
| **C64 OneROM Configurator** | C64 utility | The 1541 OneROM Selector reads the installed catalog and selects a drive ROM profile and IEC address over IEC; it does not create or flash ROM images. |
| **OneROM CLI** | Setup and maintenance | Scans for boards, inspects and programs firmware, and verifies flashed images. It is separate from the HUD application. |

Control and Monitor firmware images are different board roles and are not
interchangeable. See the [validation matrix](docs/VALIDATION_MATRIX.md) for
what has been exercised on hardware and the boundaries of that evidence.

### C64 public menu image

The public repository includes a [Fire-24-F C64 menu image for OneROM v0.8.2](docs/C64_PUBLIC_MENU_V0.8.2.md), built from the public ROM library. It offers the stock Original, DolphinDOS 2.0, and SpeedDOS+ 2.7 KERNALs; it contains no JiffyDOS or S-JiffyDOS. **If you use the optional Ultimate 1541 cartridge with the OneROM C64 Bootloader, leave the cartridge’s alternate KERNAL setting disabled. If you configure an alternate KERNAL on the cartridge, holding the Commodore (C=) key during startup boots the C64 with that KERNAL instead of opening the OneROM menu.** The MIT-licensed [selector source and bootloader](c64-kernal-selector/README.md) remain available with the reproducible image build recipe.

### C64 KERNAL selector bootloader

The selector source documents the required 140 ns address-monitor setting and C= startup behavior. The C64 public menu image embeds this bootloader with its public KERNAL choices.

### C64 OneROM configurator

The repository also includes the **1541 OneROM Selector R20 V1.4.34** for
selecting a catalogued drive-ROM profile and IEC address from a Commodore 64.
Its BASIC source, tokenizer, reproducible build wrapper, PRG, checksums, and
documentation are in [the configurator package](<C64 Configurator/README.md>).
The owner reports that the full V1.4.33 hardware test passed; V1.4.34 updates
the displayed version for OneROM v0.8.2 and retains that tested behavior. See the
[release notes](<C64 Configurator/CHANGELOG.md>) and
[test record](<docs/C64_CONFIGURATOR_R20_V1.4.33_TEST.md>).

## Drive ROMs you can use

The current public [v0.8.2 r21 Basic image](docs/PUBLIC_FIRE24G_RELEASES.md)
contains four selectable drive ROM profiles. Choose the matching C64 KERNAL
for fast DOS features; a drive ROM and a C64 KERNAL are separate things.

| Drive profile | Matching C64 KERNAL | Extra hardware / notes |
| --- | --- | --- |
| **DOS 2.6 Original** | Stock Commodore KERNAL | Standard IEC. Default startup profile. |
| **DOS 2.6 1541-II** | Stock Commodore KERNAL | Standard IEC; this profile was tested in a longboard 1541. |
| **SpeedDOS** | English SpeedDOS+ KERNAL | Parallel cable for fast transfer. IEC works with the parallel fast path disabled. |
| **DolphinDOS 2.0** | DolphinDOS 2.0 KERNAL | Parallel cable and compatible drive-side RAM for its fast path. |

### Parallel cable adapter

For SpeedDOS and DolphinDOS 2.0 parallel transfers, see Sven Petersen's
[1541 Parallel Adapter – SpeedDOS](https://github.com/svenpetersen1965/1541-parallel-adapter-SpeedDOS).
This simple, inexpensive adapter has been tested in our 1541 with both DOSes.
The selected 1541-side Rev. 0 VIA adapter leaves the UB3 OneROM USB port
accessible instead of covering it.

The adapter uses separate drive-side and C64 user-port boards. Their Gerber
archives are available here:

- [1541 VIA Parallel Adapter, Rev. 0 Gerbers](https://github.com/svenpetersen1965/1541-parallel-adapter-SpeedDOS/blob/master/1541_VIA_Parallel_Adapter/Rev.%200/Gerber/VIA_PAR_Adapter_v0_gerber.zip)
- [User Port Parallel Adapter, Rev. 0 Gerbers](https://github.com/svenpetersen1965/1541-parallel-adapter-SpeedDOS/blob/master/UserP_Parallel_Adapter/Rev.%200/Gerber/UP-PAR-Adaptor_v0a_gerber.zip)

### RAMBoard requirements and uses

The documented **S-JiffyDOS 1541** profile requires a drive-side RAM expansion
that exposes 8 KiB at `$8000–$9FFF`; this project targets the original CLD
RAMBoard. The **DolphinDOS 2.0 parallel fast path** also needs compatible
drive-side RAM and a parallel cable. Standard DOS and JiffyDOS serial operation
do not require a RAMBoard.

A RAMBoard also enables RAM-aware copier features. **Maverick 5.04's RAMBoard
Nybbler** requires 8 KiB of drive RAM and can read and write whole tracks; see
the [Maverick manual](https://www.c64copyprotection.com/wp-content/uploads/2013/02/The_Maverick_V5_Manual.pdf#page=12)
and [Maverick 5.04 on CSDb](https://csdb.dk/release/?id=18107).

For a finished board, see [ProtoVision's 1541/1571 RAMBoard listing](https://www.protovision.games/shop/product_info.php?products_id=198).
Choose a version for your exact drive and check current availability and
installation requirements before ordering; installation in a 1541C can be
difficult.


The historical v8.1 r21 image started with **DOS 2.6 Original** and IEC
address **8**. It omitted JiffyDOS and S-JiffyDOS. Its drive-test record
remains available at [R21 BASIC hardware test](docs/R21_BASIC_HARDWARE_TEST_2026-11-16.md).
All four r21 drive profiles use the three-page **C/A/E layout** and require
the documented **74LS138 decoder wiring** (X1 to `/Y5`, pin 10; X2 to `/Y7`,
pin 7). The complete ROM composition is in
[`releases/r21-basic-no-jiffydos-compose.json`](releases/r21-basic-no-jiffydos-compose.json).
Use the stock two-ROM image for a direct X1 socket-wiring setup.

The separate [stock two-ROM image](https://github.com/benkrall1973/1541HUD-OneROM/releases/tag/v8.1-fire24g-ub3-images-2026-11-16)
is a historical hardware-tested image. It contains stock 1541 DOS 2.6 and the
OneROM bootloader. For current public images and their qualification status,
use the [v8.2 release index](docs/PUBLIC_FIRE24G_RELEASES.md).

The public [v0.8.2 Fire-24G R21 Basic image](firmware-control/releases/v8.2/candidates/onerom-ub3-control-fire24g-r21-basic-no-jiffydos-v0.8.2.4.bin)
updates the four-profile no-JiffyDOS R21 layout with OneROM v0.8.2 and the
tested 1541HUD USB and Host-Control plugins 0.8.2.4. The owner has confirmed
this image works on the drive. Its composition, SHA-256, build instructions,
and test record are in the [v0.8.2 release notes](docs/PUBLIC_FIRE24G_RELEASES.md).

### JiffyDOS and S-JiffyDOS

You can make private images from ROMs and tools you are licensed to use. The
public repository includes preparation notes and project-authored material,
but **does not include licensed JiffyDOS ROMs or a ready-made JiffyDOS image**.
JiffyDOS fast serial transfers need the matching licensed JiffyDOS C64 KERNAL.
S-JiffyDOS uses an 8 KiB RAMBoard shadow window at `$8000–$9FFF`; OneROM does
not provide this drive-side RAM. The documented S-JiffyDOS setup targets the
original CLD RAMBoard design. The
[original schematic](https://web.archive.org/web/20240522013822/http://d81.de/CLD-RAMBOard/RAMBOard-41.shtml)
and [installation manual](roms/ramboard/original-cld/RAMBOard-1541-Installation-1.1.pdf)
are preserved for reference. See [RAMBoard requirements and uses](#ramboard-requirements-and-uses)
for the drive-RAM requirements and purchase options. RAMBoard ][ is a separate
1541-II-oriented design and is not assumed compatible. Software that writes
to `$8000–$9FFF` while S-JiffyDOS is active can corrupt its running code. See
the [JiffyDOS](roms/jiffydos/README.md), [S-JiffyDOS](roms/s-jiffydos/README.md),
and [RAMBoard](roms/ramboard/README.md) notes.

Browse the [ROM and KERNAL library](roms/README.md) for included pages, source,
build notes, and checksums. Third-party ROM assets are not covered by this
project's MIT license; review the [asset provenance and rights notes](roms/ASSETS.md)
before reusing or redistributing them. C64 KERNALs are installed on the C64;
the UB3 images above contain drive-side ROM profiles, not a C64 KERNAL replacement.

## Get started

1. Read the [current public release index](docs/PUBLIC_FIRE24G_RELEASES.md)
   and [verified wiring guide](docs/FIRE24G-VERIFIED-WIRING.md). These images are
   for Fire-24G boards; UB3 Control and UB4 Monitor images are not interchangeable.
   Match the selected image's decoder requirement above to your physical wiring
   before flashing. The [v8.1 baseline runbook](docs/V81_BASELINE_RUNBOOK.md)
   is retained as historical reference only.
2. Close 1541HUD, connect only the board you intend to program, enter BOOTSEL,
   and scan for its serial:

   ```powershell
   ./tools/onerom-v0.6.0-hud1.exe --unrecognised scan --board fire-24-g
   ```

3. Confirm the serial and choose the image for that board. Download UB3 Control
   images from the
   [public image status and downloads](docs/PUBLIC_FIRE24G_RELEASES.md) or the
   [latest tested v8.2 GitHub release](https://github.com/benkrall1973/1541HUD-OneROM/releases/tag/v8.2-fire24g-tested-images-2026-12-14).
   For UB4, download the Monitor asset from that release; UB3 Control and UB4
   Monitor images are not interchangeable. The v8.1 GitHub release is retained
   as a historical download. Then flash the selected image with
   `program --verify`:

   ```powershell
   ./tools/onerom-v0.6.0-hud1.exe --serial <SERIAL> program `
     --firmware <PATH-TO-IMAGE.bin> --verify
   ```

   Compare the image's SHA-256 with the hash listed for that exact file in the
   release page or manifest.
4. Install and run the Windows HUD by following
   [1541HUD setup](1541hud/README.md). V0.8.0.58 is the current HUD version.
   The owner confirmed the packaged EXE starts, its menus are navigable, and
   ROM/IEC changes return applied/saved feedback on a loose Fire-24G OneROM.
   Drive-mounted behavior and media operations on this exact EXE remain
   untested. Download the
   [Windows x64 HUD executable](1541hud/releases/v0.8.0.58/1541HUD-V0.8.0.58-win-x64.exe)
   and verify it against the adjacent build record. CI also launch-smoke-tests
   the packaged EXE. Apply Only needs
   UB3 Control USB 0.8.1.17 or newer (the v8.2 plugin is 0.8.2.1). See the USB
   power and saved-address note
   near the top of this README for the Apply Only power-cycle behavior.

## Build or customize

- To build the Control firmware, follow [Build UB3 Control](docs/BUILD_UB3_CONTROL.md).
- To compose a custom drive image, start with the [ROM library](roms/README.md),
  [page preparation guide](docs/THIRD_PARTY_DOS_PAGE_PREPARATION.md), and
  [composition guide](docs/UB3_CONTROL_CLI_COMPOSITION_GUIDE.md). Examples
  are in `roms/configs/`.
- Keep private ROM inputs and custom images out of public Git. JiffyDOS is
  commercial software; use only ROMs and tools you are licensed to use.

## Repository map

For a task-based catalog of setup, build, release, hardware, and historical records, see the [documentation index](docs/README.md).

| Folder | Contents |
| --- | --- |
| `releases/` | UB3/UB4 images, composition manifests, and public release records |
| `1541hud/` | Windows HUD source, build, and release files |
| `firmware-control/` | UB3 Control firmware and plugins |
| `firmware-monitor/` | UB4 passive Monitor firmware and plugins |
| `roms/` | Drive DOS pages, KERNAL references, provenance, and ROM-free config examples |
| `c64-kernal-selector/` | MIT-licensed OneROM selector source, 8 KiB bootloader component, and build notes |
| `C64 Configurator/` | C64 drive-selector source, build tools, release PRG, and checksums |
| `docs/` | Setup, task index, wiring, build, flashing, release, and qualification records |
| `source/` | Supported OneROM source snapshot and provenance |
| `overlays/`, `consolidation/`, `qualification/` | Host patches, clean build wrappers, and qualification artifacts |
| `tools/`, `utilities/` | CLI, package validators, maintenance scripts, and ROM-page utilities |

The current source update targets the official OneROM v0.8.2 release; the v8.1
release artifacts and their hardware records remain historical. See the
[v8.2 port status and build notes](docs/FIRE24G_V82_PORT_STATUS.md) and
[source provenance](source/one-rom-v0.8.2/1541HUD-SOURCE.json),
[contribution guide](CONTRIBUTING.md), [safety notes](SECURITY.md), and
[package boundary](docs/PUBLIC_PACKAGE_MANIFEST.md).

Disconnect drive power before changing wiring. Do not connect 5 V drive
signals directly to 3.3 V OneROM GPIO. Verify the board role and serial before
flashing.
