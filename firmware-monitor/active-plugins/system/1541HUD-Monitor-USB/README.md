# 1541HUD Monitor USB plugin 0.8.2.1

This is the UB4 Monitor system plugin. It exports the passive Monitor mailbox
over exclusive CDC for 1541HUD. It does not serve drive ROMs and must be paired
with Monitor user plugin 0.8.1.32 and the v0.8.2 core built with
`HUD1541_PASSIVE_UB4`.

Build the complete Monitor image from the repository root in WSL/Linux:

```sh
export TOOLCHAIN=/path/to/arm-gnu-toolchain/bin
bash firmware-monitor/Build-Monitor-Fire24G-V0.8.2.sh
```

The wrapper builds the v0.8.2 core, applies the passive UB4 overlay, rebuilds
both Monitor plugins, composes the image and inspects it. The output is a
candidate at
`firmware-monitor/releases/v8.2/candidates/onerom-1541HUD-Monitor-UB4-fire-24-g-v0.8.2.bin`.
The standalone plugin binary is not a complete image to flash. Do not build or
flash this plugin against the normal ROM-serving core.

This custom transport does not include upstream USB 0.3.4 I2C support. See the
[v8.2 port status](../../../../docs/FIRE24G_V82_PORT_STATUS.md),
[passive wiring guide](../../../../docs/FIRE24G-VERIFIED-WIRING.md), and
[Monitor build/install record](../../../../docs/FIRE24G_V81_BUILD_AND_INSTALL.md)
for the remaining hardware qualification requirements.
