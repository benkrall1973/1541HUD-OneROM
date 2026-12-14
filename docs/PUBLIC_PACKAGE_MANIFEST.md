# Public package boundary

This document defines the public payload boundary for the 1541HUD / OneROM repository: Fire-24G firmware, C64-side tools, and ROM-library assets. It records what is public now, not a future repository plan. Use the build and wiring guides for operating instructions.
## Included and intentionally public

| Area | Reason |
| --- | --- |
| `roms/` and `roms/configs/` | Curated drive ROM/KERNAL assets, source references, RAMBoard docs, and ROM-free composition examples. JiffyDOS/S-JiffyDOS folders contain documentation and project-authored source only, without licensed payloads. See `roms/ASSETS.md` for provenance limits. |
| `utilities/rom-pages/` and `tools/maintenance/` | ROM page utility, validator, and public-boundary records. |
| `C64 Configurator/` | R20 V1.4.34 BASIC selector source, standard-library tokenizer, PowerShell build wrapper, tracked PRG, checksum manifest, and technical documentation. V1.4.33 is retained as the previous release. |
| `c64-kernal-selector/` | MIT-licensed C64 OneROM menu bootloader source and an 8 KiB compiled bootloader component. SHA-256: `D379079AED4AB1D4AE26C86C50572FDE06FF54B60F44CD1F2149BC3C7418DE9C`. It is included in the exact-hash C64 public image below. |
| `releases/onerom-C64-Fire-24-F-public-dos-menu-v0.8.2.bin` | Public Fire-24-F C64 menu image containing the bootloader plus the public Original, DolphinDOS 2.0, and SpeedDOS+ 2.7 KERNALs. It excludes JiffyDOS and S-JiffyDOS. Exact path, size, and hash are enforced by the package validator; build config and script are checked in. |
| `firmware-control/releases/v8.2/candidates/onerom-ub3-control-fire24g-r21-basic-no-jiffydos-v0.8.2.4.bin` | Owner-tested public Fire-24-G UB3 Control image with OneROM v0.8.2 and USB/Host-Control plugins 0.8.2.4. It contains the four public R21 drive profiles and no JiffyDOS. The candidate manifest pins its size and SHA-256; composition and build instructions are checked in. |
| `source/one-rom-v0.8.1` and `source/one-rom-v0.8.2` | Supported source derived from official `v0.8.1` and `v0.8.2`, with checked-in host fixes, source provenance and unsupported GUI trees excluded. |
| `overlays/host-dependencies-v0.8.1.*` and host dependency helpers/tests | Historical checksummed host patch and helpers. Current exports verify the incorporated fixes; the original snapshot is preserved in history/private backups. |
| Active `1541HUD-USB-v0.8.1` and `1541HUD-Host-Control-v0.8.1` source | UB3 integration source. USB plugin 0.8.1.18 is the current source and supports the 10 selectable ROM slots used by the r21 image. The wrapper builds both plugins against the official pinned core in an ignored work tree. |
| `firmware-monitor` README, active Monitor plugins, `shared/1541hud_mailbox.h`, manifest, and two baseline Monitor inputs | UB4 passive-monitor integration source. The wrapper exports the pinned source into an isolated work directory and applies the passive-core overlay; the checked-in OneROM bootloader and stock C000 baseline input reproduce the public UB4 Monitor image without a hidden local kit. |
| `docs/BUILD_UB3_CONTROL.md` | Short beginner path to build the Control firmware; detailed composition and engineering references remain separate. |
| ROM-free private-input instructions and UB3 CLI composition examples | Explain the two standard C/E socket layouts and optional C/A/E decoder layout. The r21 no-JiffyDOS composition uses public, checksummed ROM pages and can be rebuilt from its checked-in manifest. |
| V0.8.0.58 HUD source, launcher, tests, build script, Windows x64 executable, provenance record, and third-party notices | The owner confirmed the packaged EXE starts, its menus are navigable, and ROM/IEC changes return applied/saved feedback on a loose Fire-24G OneROM. Drive-mounted behavior and media operations on this exact executable remain untested. Apply Only requires Control USB 0.8.1.17 or newer; USB 0.8.1.18 is the current source. Apply Only restoration after a 1541-only power cycle requires UB3 to lose power; use a data-capable cable with host VBUS +5 V blocked, or power-cycle UB3 explicitly. |
| `docs/FIRE24G_V81_BUILD_AND_INSTALL.md`, `docs/FIRE24G_V81_ENGINEERING_DOSSIER.md`, and sanitized wiring/build documentation | Hardware integration, prerequisites, flash/recovery, GPIO, LED and acceptance contract. |
| Named Fire-24G images and manifest-pinned v0.8.2 candidates | UB3 Control stock two-ROM V51 baseline, separate stock two-ROM V53 Apply Only candidate, UB4 passive Monitor image, and the public no-JiffyDOS v0.8.2 R21 candidate. Exact candidate hashes are enforced by the package validator. The checked-in R21 v0.8.2 composition manifest is `releases/r21-basic-no-jiffydos-v0.8.2-compose.json`; build it with `consolidation/scripts/build-control-v0.8.2.sh`. |

## Explicit exclusions

| Area | Why it is excluded |
| --- | --- |
| `roms/private/` and arbitrary ROM payloads | `roms/private/` is ignored by Git and excluded from public packages. Only exact asset files listed in `roms/ASSETS.sha256` are permitted. |
| Any unlisted complete OneROM firmware `.bin` | Only the named Fire-24G images, the two manifest-pinned public v0.8.2 Fire-24G candidates, and the exact-hash C64 Fire-24-F public menu image are allowed. ROM-library inputs follow their own exact asset allowlist. |
| Other files under `firmware-*/releases/`, historical EXEs, `outputs/`, `work/`, and build kits | Generated artifacts, private R20 candidates, or third-party material not cleared for public redistribution. |
| Any unlisted `.PRG` file, including custom ROM/configuration payloads | Only the V1.4.33 and V1.4.34 C64 Configurator release programs are allowed by the package validator. |
| Licensed JiffyDOS ROMs and C64 KERNALs; S-JiffyDOS generated images/pages | JiffyDOS is commercial software. Public folders contain documentation and project-authored source only; builders supply licensed inputs. The public C64 menu image contains no JiffyDOS or S-JiffyDOS payloads. |
| USB serial numbers, local paths, SSH helpers, and local diagnostics | Operator/machine-specific information. |

The package validator at `tools/maintenance/Test-Public-Package.ps1` enforces
the structural portion of this boundary. It does not decide copyright status;
maintainers must still review proposed additions.

The pinned OneROM sources also include synthetic ROM-parser test fixtures under
`source/one-rom-v0.8.1/images/test/` and `source/one-rom-v0.8.2/images/test/`. These are deterministic test data, not
Commodore DOS or C64 KERNAL images; the package validator permits only the
enumerated upstream fixtures there.

## Builder-supplied private inputs

A public build can compile the firmware bases and project plugins once the
documented toolchain prerequisites are supplied. The UB4 Monitor composition
is fully reproducible from its tracked baseline inputs. UB3 Control image
composition still requires ROM inputs and a private composition manifest. The
public package defines a `roms/private/` directory ignored by Git; JiffyDOS
inputs remain owner-supplied and are not fetched by the build tools.

At minimum the templates need:

1. legal 8 KiB C/E pages for a standard Lower or Upper socket build;
2. legal 8 KiB C/A/E page triplet(s) only for the optional three-page build;

The public documentation must say which files are needed, where they are
expected, their exact 8 KiB size, and their private-build SHA-256 reference.
Do not add JiffyDOS binaries or generated S-JiffyDOS outputs. The curated
stock, SpeedDOS+, DolphinDOS, and original CLD RAMBoard utility-disk files are
explicitly enumerated and hash-checked. The RAMBoard D64 is a utility disk, not
a drive ROM. See [notices](../NOTICE.md) and the
[asset list](../roms/ASSETS.sha256).

## Deferred scope

- Exact source/build provenance for the checked-in SpeedDOS+ profile.
- DOSNAME D64/PRG diagnostic utility is not included; its provenance and license must be cleared before adding it.
- Detailed per-step setup and results for the owner-reported V1.4.33 C64 hardware test were not supplied; see the test record for the stated boundary.
- Additional complete OneROM firmware binaries beyond the named Fire-24G releases/candidates and the single public C64 menu image. The private full C64 menu image remains in the private ROM repository.
