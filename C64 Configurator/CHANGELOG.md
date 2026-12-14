# C64 OneROM Configurator Change Log

## R20 V1.4.34 — 2026-12-13

- Updated the startup title to identify OneROM firmware v0.8.2 and bumped the
  configurator version to V1.4.34. No selection or IEC behavior changed; the
  V1.4.33 hardware-tested behavior is retained.

## R20 V1.4.33 — 2026-12-07

- Added temporary IEC address entry from 4 through 30. The typed value is shown
  in the input brackets and one-digit values are displayed with a leading zero.
- Kept the vertical address list (8–11) dedicated to the persistent boot
  address. `S` saves that selection to NV2 and verifies the value by reading it
  back; `C` applies the typed address temporarily and does not save it.
- Added a centered `SAVING...` status during the boot-address save operation,
  and clear the progress text before showing success or failure.
- Improved IEC screen spacing and alignment, including the saved-address gap,
  boot-address key hint, centered command-help lines, and no-change feedback.
- Fixed the service exit/query failure encountered after releasing the OneROM
  service.
- Kept validation for the temporary address range: addresses 0–3 are reserved
  by the C64 KERNAL, and 31 is an IEC control command; only 4–30 can be entered.

### Validation

The owner reports that the full V1.4.33 hardware test passed and that the
changes are working. The test setup and per-step log were not supplied. The
reproducible build wrapper verifies the checked-in BASIC source, tokenizer,
manifest, and PRG artifact; see the [technical guide](Technical%20Guide.md)
and [hardware test record](../docs/C64_CONFIGURATOR_R20_V1.4.33_TEST.md).
