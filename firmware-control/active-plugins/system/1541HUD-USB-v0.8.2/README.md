# 1541HUD Control USB plugin 0.8.2.1

This is the UB3 Control system plugin for the v8.2 firmware line. It retains
the project features from the v8.1 plugin: ROM selector control, temporary IEC
address apply, saved settings, write-protect control and status, LED policy,
and the HUD CDC protocol. Its picoboot transport glue is ported to the API
shipped with OneROM v0.8.2.

Build the complete Control image from the repository root in WSL/Linux with:

```sh
bash consolidation/scripts/build-control-v0.8.2.sh roms/private/my-drive.json
```

Use a private composition JSON based on a v8.2 template in `roms/configs/`.
The image needs the UB3 early-reset core overlay and Host-Control plugin
0.8.2.1. The standalone plugin binary is not a complete image to flash.

This custom plugin does not include upstream USB 0.3.4 I2C support.
