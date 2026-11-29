# JiffyDOS drive ROM

## What it is

JiffyDOS is a commercial DOS replacement with a drive-side ROM and a matching
computer-side KERNAL. Its high-speed protocol is serial; do not confuse it
with a parallel fastloader.

## Required lawful inputs

- A licensed JiffyDOS drive ROM for the exact 1541 family being targeted.
- A licensed JiffyDOS C64 KERNAL if you want JiffyDOS host-side fast serial
  transfers. A stock C64 KERNAL can still use ordinary IEC.
- The official install/user documentation for the licensed release.

Get the software and manuals from the [official JiffyDOS
site](https://www.jiffydos.com/). The public repo links there rather than
re-hosting the manuals or ROM bytes.

## Build procedure

1. Keep the original licensed image unchanged as the source of record.
2. Record its model, version, byte count, and local SHA-256 in the private
   build record.
3. Split only after confirming the image's documented memory map and order.
   For a verified 16 KiB C/E image, use the page splitter's `CE` mode. For a
   documented 24 KiB C/A/E image, use `CAE`. Do not infer the layout from a
   filename.
4. Compose the private pages with the matching OneROM template and verify
   each page is 8192 bytes.
5. Test DOS identification, directory, load, save, reset, and the host KERNAL
   pairing separately.

This guide does not describe how to manufacture or distribute a JiffyDOS
image. A lawful license for the source is required.

## PiffyDOS patch-only material

The `patches/` subfolder contains a PiffyDOS 1.36 IPS delta for a licensed
8 KiB C64 JiffyDOS 6.01 KERNAL. It contains no complete JiffyDOS or PiffyDOS
ROM. Keep and obtain the base KERNAL under its own license; the patch does not
grant ROM rights or claim that PiffyDOS is open-source. The upstream PiffyDOS
documentation says the patcher is distributed through its download area, and
the JiffyDOS download site lists a PiffyDOS patch-only product. See the
[patch record](patches/README.md), [PiffyDOS documentation](https://weaselsworld.com/piffydos-documentation/),
and [patch-only listing](https://www.jiffydos.de/17-c64sx64).

