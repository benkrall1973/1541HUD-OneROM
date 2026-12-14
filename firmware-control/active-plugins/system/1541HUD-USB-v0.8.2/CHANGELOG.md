# 1541HUD Control USB plugin changelog

## 0.8.2.4

- Select IEC 8 with SEL_A LOW and IEC 9 with SEL_A HIGH on the modified
  Fire-24G address-control path. Verify the output direction and driven level
  for both runtime Apply Only and saved boot-address application.

## 0.8.2.1

- Ported picoboot transport initialization to upstream OneROM v0.8.2.
- Retained the v8.1 selector, temporary IEC apply, write-protect, RGB policy,
  CDC, and USB DPRAM behavior.
- Updated the selector version response to `V0.8.2.01`.

This custom transport does not include upstream USB 0.3.4 I2C support.
