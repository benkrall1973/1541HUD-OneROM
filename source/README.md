# OneROM v0.8.2 source

[one-rom-v0.8.2/](one-rom-v0.8.2/) is the current 1541HUD build snapshot, based on [upstream v0.8.2](https://github.com/piersfinlayson/one-rom/tree/00cee160b74d8c6f850b4fa749c30c182f5e318d). It retains the project's host dependency changes and excludes Studio and the Studio prototype. See the [source manifest](one-rom-v0.8.2/1541HUD-SOURCE.json) and [Fire-24-G port notes](../docs/FIRE24G_V82_PORT_STATUS.md).

For the complete source including Studio, see the [upstream 0.8.2 release branch at 9c9b051](https://github.com/piersfinlayson/one-rom/tree/9c9b0517b3c6c49f0a2626cde9a7bfc8e7c12257). This revision differs from the release tag in six changelogs and rust/Cargo.lock.

## Historical OneROM v0.8.1 build baseline

`one-rom-v0.8.1/` is the preserved baseline for historical v0.8.1 builds. It is the exact signed upstream `v0.8.1` release tag
(`a21dcbf8e87a74f56c03b23ecdd4055192c7655e`) from Piers Finlayson's One ROM
repository.

It is intentionally stored in this repository so a clean clone has the exact
source required for the qualified build. Do not replace it with a live upstream
pull without an explicit review, integration, build, and hardware-test pass.

The v0.8.1 UB3 Control and UB4 Monitor wrappers build directly from this tree. UB3's
1541-specific behaviour is provided by its custom USB and Host-Control plugins;
the core remains the official v0.8.1 release.
