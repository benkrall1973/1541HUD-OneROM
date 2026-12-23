# Public repository documentation index

Use this index to find the maintained setup, build, release, hardware, and ROM guidance. Dated test records preserve evidence for a specific build or setup; they do not automatically replace the current release or instructions.

## Setup and operation

- [Current release index](PUBLIC_FIRE24G_RELEASES.md) — current v8.2 images, downloads, and qualification status.
- [Build and install](FIRE24G_V81_BUILD_AND_INSTALL.md) — prerequisites and supported installation path.
- [Verified wiring](FIRE24G-VERIFIED-WIRING.md) — UB3 Control and UB4 Monitor wiring.
- [Windows CLI](WINDOWS_CLI.md) — scan, inspect, program, and verify.
- [Development computer setup](DEVELOPMENT-COMPUTER-SETUP.md) — Windows and WSL/Linux tools for building OneROM, 1541HUD, and the C64 utilities.
- [Desktop session handoff](CHATGPT_DESKTOP_HANDOFF.md) — set up the public repository in a fresh ChatGPT desktop/Codex session.

The [v8.1 baseline runbook](V81_BASELINE_RUNBOOK.md) is a historical record,
not the current branch baseline.

## Build and image composition

- [Build UB3 Control](BUILD_UB3_CONTROL.md) — short build path.
- [UB3 CLI composition guide](UB3_CONTROL_CLI_COMPOSITION_GUIDE.md) — image layouts and composition workflow.
- [Third-party DOS page preparation](THIRD_PARTY_DOS_PAGE_PREPARATION.md) — page sizing and input handling.
- [Clean source build](CLEAN_SOURCE_BUILD.md) — clean build procedure.
- [Host dependency overlay](HOST_DEPENDENCY_OVERLAY.md) and [dependency audit](HOST_DEPENDENCY_AUDIT_2026-11-17.md) — pinned host fixes and their audit record.
- [C64 OneROM menu bootloader](../c64-kernal-selector/README.md), [C64 drive selector](<../C64 Configurator/README.md>), and [drive ROM catalog](../roms/README.md) — separate C64-side tools and drive-side ROM resources.

## C64 KERNAL menu

- [Public OneROM v0.8.2 C64 menu image](C64_PUBLIC_MENU_V0.8.2.md) — public ROM choices, image hash, rebuild instructions, and Ultimate1541 compatibility warning.

## Releases and qualification

- [Fire-24G release index](PUBLIC_FIRE24G_RELEASES.md) — current public images, download locations, and board matching.
- [Validation matrix](VALIDATION_MATRIX.md) — what has and has not been exercised.
- [r21 hardware test](R21_BASIC_HARDWARE_TEST_2026-11-16.md) — reported profiles and control tests.
- [Release checklist](RELEASE_CHECKLIST.md) — packaging requirements.
- [Public package boundary](PUBLIC_PACKAGE_MANIFEST.md) — exact public payload rules and exclusions.

## Hardware and integration

- [Fire-24G engineering dossier](FIRE24G_V81_ENGINEERING_DOSSIER.md) — integration design and acceptance contract.
- [UB4 Monitor LED retest](UB4_MONITOR_08132_LED_RETEST.md) — dated Monitor evidence.
- [ROM asset provenance](../roms/ASSETS.md) and [ROM checksums](../roms/ASSETS.sha256).

## Historical investigations

Use the release index and validation matrix for current status; these files record specific experiments and dates.

- [Stock Control loose-board test](STOCK_CONTROL_LOOSE_TEST_2026-11-10.md).
- [Stock Control drive test](STOCK_CONTROL_DRIVE_TEST_2026-11-10.md).
- [Apply Only candidate record](STOCK_CONTROL_APPLY_ONLY_CANDIDATE_2026-11-10.md).
- [Source security cleanup](SOURCE_SECURITY_CLEANUP_2026-11-10.md).
- [Dependency alert triage](DEPENDENCY_ALERT_TRIAGE.md) and [host dependency validation data](host-dependency-validation.json).

## Policy and provenance

See [contribution guidance](../CONTRIBUTING.md), [security reporting](../SECURITY.md), the [public package boundary](PUBLIC_PACKAGE_MANIFEST.md), and the [ROM asset notes](../roms/ASSETS.md) before changing files or adding payloads.
