# Fire-24G OneROM v0.8.2 Port Status

This is the v8.2 source port record. Upstream OneROM v0.8.2 is pinned at
`00cee160b74d8c6f850b4fa749c30c182f5e318d`, released December 10, 2026. The
earlier v8.1 tag and its hardware records remain historical; this page records
the v8.2 candidates and their current qualification boundary.

## What changed

- Updated the supported OneROM source tree and dependency lock to v0.8.2 while
  retaining the repository's host dependency pins and excluding upstream GUI
  trees.
- Kept the UB3 early reset interlock and OTP output initialization overlay for
  the Control build.
- Ported the UB4 passive overlay to the v0.8.2 firmware API. The Monitor still
  starts in standby, cannot start ROM-serving PIO state machines, and cannot
  drive bus/header GPIO outputs.
- Rebased the custom Host-Control plugin on upstream Host-Control 0.1.8 while
  preserving 1541HUD IEC boot-address selection, NV2 persistence, and the
  cooperative yield around flash commits. This includes upstream
  `GET_SERVED_SLOT_INFO`, the slot-configuration refusal checks, and the
  first-`SET_AUX` stack-overflow fix.
- Ported the custom Control and Monitor USB picoboot glue to the v0.8.2
  transport API. Both custom plugins retain their 1541HUD-specific USB
  behavior.

The custom USB plugins do not include upstream USB 0.3.4's I2C transport. The
release notes' I2C feature therefore is not part of these Control or Monitor
images.

## Rust dependency security update

GitHub Dependabot reported five `zip` advisories against
`source/one-rom-v0.8.2/rust/Cargo.lock`. The vulnerable `zip` 8.6.0 came from
Airfrog CLI 0.1.0's `zip = "8.2"` requirement. The supported source now vendors
that small upstream crate and raises the requirement to `zip = "9.5"`; the
workspace lockfile resolves only `zip` 9.5.0. Airfrog recovery remains enabled.
The vendor origin, single dependency change, license, and file hashes are
recorded in `source/one-rom-v0.8.2/1541HUD-SOURCE.json` and the vendor README.

## IEC address 8/9 correction

The v0.8.2.3 image saved NV2=9 and accepted `ROMIEC_NOW=9`, but the C64 still
found the drive at address 8. Device inspection showed SEL_A/GPIO26 released
as an input reading low. On the owner's modified Fire-24G SEL_A path, address
9 must be actively driven HIGH. USB Apply Only and Host-Control boot startup
now drive LOW for address 8 and HIGH for address 9, and verify output direction
and level. This high-drive behavior is specific to the owner's modified board;
stock Fire-24G documentation identifies GPIO26 as 3.3V-only.

The v0.8.2.4 private r20 image has been flashed to Control serial
`9CCDD432EB4A1A98` with flash readback verification. After the owner removed
pin 15 from the parallel-cable interposer, the owner confirmed the v0.8.2 image
passes the IEC address change.

## Build evidence

Builds used WSL Ubuntu 22.04, Rust/Cargo 1.99.0, and Arm GNU Toolchain
15.3.Rel1.

| Artifact | Result |
| --- | --- |
| v0.8.2 supported-source dependency check | Passed |
| UB3 Control core with early-reset and OTP overlays | Built, 48,812-byte base firmware |
| Control USB plugin 0.8.2.1 | Compiled and linked |
| Host-Control plugin 0.8.2.1 | Compiled and linked |
| UB4 Monitor core with passive overlay | Built, 44,508-byte base firmware |
| Monitor USB plugin 0.8.2.1 | Compiled and linked |
| Monitor user plugin 0.8.1.32 | Compiled and linked against the v0.8.2 API headers |
| UB4 Monitor composed image | Flashed and readback-verified on serial `77920CCCA13D0FC9`; running v0.8.2 with Monitor USB 0.8.2.1, Monitor user plugin 0.8.1.32, slot 0 standby; owner reports all expected Monitor feedback |
| UB3 Control composed image | Built and inspected as OneROM 0.8.2 / Fire-24G with public stock DOS 2.6 two-ROM set |

The Monitor image is 229,376 bytes with SHA-256
`cbdb29fbe26a288920a89e6cb31bb5fdf0320948bdb4d04ce6474061b8a9a648`.
It is stored at
`firmware-monitor/releases/v8.2/candidates/onerom-1541HUD-Monitor-UB4-fire-24-g-v0.8.2.bin`.

The Control stock image candidate is 262,144 bytes with SHA-256
`dd795cc8a1f19b3dc6c9a9de7cd933a61ed721fe1941cda4ad7f563f8ecaadd8`.
It is stored at
`firmware-control/releases/v8.2/candidates/onerom-ub3-control-fire24g-v0.8.2.bin`.
Its composition is recorded in `releases/stock-2rom-v0.8.2-compose.json`.
For local ROM collections, use the updated v8.2 templates in `roms/configs/`.

Both image records and hashes are in `releases/v8.2-candidate-manifest.json`.

## Qualification boundary

The UB4 Monitor v0.8.2 image has been flashed and inspected on the device; the
owner reports it provides all expected feedback. Specific USB reconnect and
LED persistence outcomes were not separately recorded. The private full r20
Control image is flashed and the owner confirms IEC address switching works
after the interposer correction. The separate public stock two-ROM Control
candidate remains unflashed. See `docs/RELEASE_CHECKLIST.md` for the remaining
checks.

Upstream release notes: https://github.com/piersfinlayson/one-rom/releases/tag/v0.8.2
