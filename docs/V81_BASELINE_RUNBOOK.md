# Historical v8.1 consolidated baseline

This document records the v8.1 Fire-24G baseline. It is retained for historical
test and recovery context; it is not the current public branch baseline. For
current image versions and qualification status, use
[`PUBLIC_FIRE24G_RELEASES.md`](PUBLIC_FIRE24G_RELEASES.md).

| Component | Version |
| --- | --- |
| OneROM base | Official v0.8.1, commit 1b189260d85a5feced19e969399986f5f1d1cabe |
| Control USB / Host-Control | 0.8.1.16 / 0.8.1.5 |
| Monitor USB / capture | 0.8.1.5 / 0.8.1.32 |
| Desktop HUD | 0.8.0.51 |

HUD V0.8.0.53 is a separate Apply Only candidate and requires the stock UB3
two-ROM candidate with Control USB 0.8.1.17. Do not pair V53 Apply Only with
the USB 0.8.1.16 baseline image. Candidate installation and test boundaries
are in `PUBLIC_FIRE24G_RELEASES.md`.

## Improvements and test scope

Control preserves NV boot selection, UB3 reset interlock, cooperative USB/NV
save handling, IEC 8/9, C46 reset, optional WP override/feedback and RBCP.
The native C000 page plus decoded A000/E000 pages retain the 74LS138 mapping.
ROM and IEC Apply+Save were drive-tested while USB continuously powered OneROM.
Apply Only is a separate runtime-only operation: it changes SEL_A without
writing NV2. If a 1541-only power cycle must restore NV2 while the USB data
connection stays attached, use a data-capable cable with host VBUS +5 V blocked
(D+/D− and ground must remain connected), or fully power-cycle UB3. A normal
powered USB cable can keep UB3 alive and preserve the temporary address.

Monitor uses the official plugin API and USB pins. Its passive core does not
start ROM-serving PIO, refuses leaving standby and restricts GPIO output to
board LEDs. Framed commands, bounded transmit buffering and diagnostics improve
USB transport. ABI31, PIO/DMA sampling, V51 telemetry and LED policy persist.

Monitor 0.8.1.30 invalidates stale RPM track-zone evidence after seeks and
capture gaps. RPM resumes only after a fresh valid physical header. Retesting
recorded 145 STATUS samples with R=0 Q=0, 113 RPM reports at 300.53–300.68 and
nine passing header checksums. No stale-zone 332–333 RPM spike was observed.

Monitor .32 retains the RPM repair and adds checksum-gated sector coverage
and truthful pending/saved/failed LED replies. The .31 drive log contained
187 STATUS records with R=0 Q=0 and 122 RPM readings at 300.53–300.68.
For .32, the user confirmed LED ON/OFF during disk reads and ON-state
persistence after a complete power cycle. No .32 serial retest log was supplied;
reply-state corner cases and bad-checksum rejection were tested natively.

The public Monitor image uses default NV; the drive-tested image differed only
in preserved device settings. Public packaging additionally replaces two
absolute TinyUSB diagnostic filenames with equal-length portable strings.
Exactly 212 diagnostic-prefix bytes change; all other default-image bytes,
instructions, addresses and terminators are unchanged. The sanitizer is at
tools/maintenance/Sanitize-Monitor-Diagnostics.ps1. The private archive retains
the exact flashed image. The public stock Control two-ROM image was composed
with the tested core/plugins, tracked baseline pages and standard DOS 2.6. The
user flashed and tested that exact image in a 1541 on 2026-11-10: stock DOS
booted, a game loaded, IEC address and ROM settings saved, write protection
and reset worked, and Control/Monitor operated on the drive. Full USB
disconnect/reconnect persistence was not reported. See
STOCK_CONTROL_DRIVE_TEST_2026-11-10.md and its machine-readable record. The
earlier one-slot image's 47 loose-board checks remain documented separately.
Its tested binary, like the checked-in .16 and .17 release images, may still
report `MAX=11` for an invalid IEC address. The project USB plugin source now
reports `MAX=9`, but the published images were not rebuilt for that text-only
source correction. All these builds accept only IEC 8/9. See
STOCK_CONTROL_LOOSE_TEST_2026-11-10.md.
The private drive ROM collection, device identifiers and recovery dumps stay
private. Public image hashes and sizes are in releases/v8.1-manifest.json.

## Build, flash and recovery

Use WSL/Linux, Arm GNU 15.3.rel1, Make, Rust/Cargo 1.99.0 (the CI-selected
version; the Control wrapper's 1.93 minimum is only a lower-bound check), and
the OneROM CLI. Build Control with
consolidation/scripts/build-control-v0.8.1.sh and owner-supplied lawful ROMs.
Build Monitor with firmware-monitor/Build-Monitor-Fire24G-V0.8.1.sh, setting
TOOLCHAIN and ONEROM_CLI. Its PowerShell wrapper accepts Linux paths via WSL.
Never interchange the role-specific core overlays or finished images.

Close HUD, identify the intended board explicitly, and back up before flashing.
Use the bundled CLI with --verify, rescan after reboot and inspect plugin
versions. See PUBLIC_FIRE24G_RELEASES.md for commands. A transient reboot
enumeration error requires a rescan and readback, not an assumption of failure.

Run tools/maintenance/Test-Public-Package.ps1 -PackageRoot . and
python -m unittest discover -s 1541hud/tests -v. Native Monitor tests cover
framing, queue bounds/backpressure and RPM validity. Hardware acceptance does
not certify every board revision or disk format.

## Consolidation decisions

The v8.1 branch starts from the public official-core upgrade and imports the
tested firmware source without private history. The older boot-selection fix
is superseded by Host-Control 0.8.1.5. Security branch history was reconciled;
the firmware baseline intentionally retains the exact tested upstream snapshot.
The supported wrappers now apply the separately validated host dependency
overlay described in HOST_DEPENDENCY_OVERLAY.md. The older prototype
Dependabot lockfile candidate is not substituted for that snapshot.

The six older public branches were retired after their exact tips were
archived privately under archive/public-2026-11-09/. The old r1 release and
its original downloaded images are also backed up privately. The current
release replaces the old pinned Monitor firmware. Historical recovery images
remain private; this cleanup does not rewrite public Git history.
Automatic drive power-off sensing is not implemented. Apply+Save persists NV0
(ROM slot) and NV2 (IEC address) and uses a controlled OneROM reboot; Apply
Only changes the live selector without saving. A drive-only power cycle does
not reload NV2 if USB VBUS keeps UB3 powered. For that behavior, use a
data-capable VBUS-blocking cable or fully power-cycle UB3. The separate C64
configurator release remains deferred. RBCP support stays present. RPM assumes
standard DOS SYNC counts; nonstandard disk formats need separate qualification.

Both complete source builds and the repeatable checker passed on 2026-11-09.
See [clean source-build verification](CLEAN_SOURCE_BUILD.md) for prerequisites,
commands, tool versions, results and the synthetic-image safety boundary.
