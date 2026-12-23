# OneROM Development Computer Setup

This guide lists the software needed to rebuild the OneROM firmware images and the related 1541HUD and C64 Configurator projects on a new Windows computer. It is based on the build scripts and pinned tool versions in this repository and its OneROM v0.8.2 source snapshot.

## Recommended setup

Use **Windows 11 with WSL2 and Ubuntu** for OneROM firmware and plugin builds. The OneROM build uses GNU Make and Unix shell tools, and the project recommends a Linux or macOS environment for firmware work. Docker Desktop is an alternative: the OneROM project provides a build container with its Linux build dependencies installed.

Keep the Windows tools and Linux tools distinct. The HUD and C64 Configurator wrappers run in Windows PowerShell; the RP2350 firmware, plugin, and C64 KERNAL-selector builds are most straightforward in WSL/Linux.

## Install for OneROM firmware and plugin images

### WSL2 / Ubuntu build tools

Install these in the Ubuntu distribution:

- **Git** — source checkouts and build scripts that clone plugin dependencies.
- **GNU Make and host C/C++ build tools** — install `build-essential`.
- **curl**, **pkg-config**, and **jq**.
- **libcurl**, **libzip**, and **json-c** development packages: `libcurl4-openssl-dev`, `libzip-dev`, and `libjson-c-dev` on Ubuntu.
- **Python 3** — helper scripts use Python; some require only the standard library.
- **cc65** — needed for the C64 KERNAL selector, including `cc65`, `ca65`, and `ld65`.

Example:

```bash
sudo apt update
sudo apt install -y git build-essential curl pkg-config jq \
  libcurl4-openssl-dev libzip-dev libjson-c-dev python3 cc65
```

### Arm bare-metal compiler

Install the **Arm GNU Toolchain for `arm-none-eabi`**. It compiles the RP2350 firmware and the OneROM and 1541HUD plugins. The OneROM v0.8.2 source pins **15.3.Rel1** in `ci/arm-toolchain-version`; use that project pin for repeatable builds rather than whatever version the package manager happens to serve today.

The OneROM source includes `ci/install-arm-toolchain.sh` to download and verify the pinned toolchain. Set `TOOLCHAIN` to its `bin` directory when a Makefile needs it.

### Rust

Install **Rust using rustup**, including Cargo. OneROM uses Rust crates during image generation, including metadata and firmware configuration generation, so Rust is needed even though the RP2350 firmware itself is C.

- **Stable Rust:** needed for the regular OneROM build and Rust tools.
- **Nightly Rust:** only needed for OneROM Lab. The source pins `nightly-2026-08-09` in `rust/lab/rust-toolchain.toml`, with `clippy`, `rustfmt`, and target `thumbv8m.main-none-eabihf`.

You do not need the Lab nightly just to build ordinary OneROM images.

## Image composition and programming

A base firmware build produces the generic RP2350 firmware. A board-specific image is then composed from that base, a OneROM config, ROM payloads, and any plugins.

- **OneROM CLI (`onerom` / `onerom.exe`)** — needed to compose configured images, inspect them, and program devices. A prebuilt CLI is sufficient; building the CLI itself is not required just to build images.
- **Git and network access** — the USB plugin Makefile fetches its pinned `picobootx` and `pico-sdkless` dependencies if they are absent.
- **picotool (optional)** — converts the base firmware `.bin` to `.uf2` and supports certain inspection/programming tasks. Without it, the regular `.bin` build still completes.
- **probe-rs (optional)** — useful for SWD flashing and debug logging. It is not needed when using USB programming or only producing image files.

The source image/configuration inputs matter too. Preserve your OneROM configs, build overlays, custom plugin sources, and private licensed ROM payloads. ROM payloads and credentials should be transferred securely and should not be added to a public repository unless their licenses permit it.

## 1541HUD OneROM firmware

The 1541HUD Control and Monitor firmware/plugin Makefiles call `arm-none-eabi-gcc` and `arm-none-eabi-objcopy`, so they need the same **GNU Make**, **Arm `arm-none-eabi` toolchain**, and **Git** setup described above. Use their build wrappers from WSL/Linux where the project guide specifies that environment.

Also preserve the private build inputs that the wrappers refer to: overlays, plugin inputs, board configs, and any ROM files. A clean Git checkout alone may not contain every local/private input used by a tested image.

## 1541HUD Windows application

To run the HUD from Python source on Windows:

- **Python 3.12** with pip and the Windows Python launcher (`py`).
- **Tcl/Tk**, installed with Python, for the GUI.
- **pyserial 3.5** for USB serial communication.

To rebuild the standalone Windows `.exe`, also install:

- **Nuitka 4.3.5**, pinned in `1541hud/requirements-build.txt`.
- A Windows C compiler toolchain supported by Nuitka.

The repository has a prebuilt executable, so Python/Nuitka are only needed to run the Python source or rebuild the executable. Installing a pip package named `tkinter` is not required; Tkinter comes with the appropriate Python installation.

## C64 Configurator and KERNAL selector

These are separate builds with different requirements:

- **C64 Configurator PRG:** Windows PowerShell and Python 3. Its tokenizer uses only Python’s standard library; no pip packages are needed.
- **C64 KERNAL selector image:** cc65 and GNU Make, preferably in WSL/Linux. Its Makefile invokes `cc65`, `ca65`, and `ld65`.

The Configurator PRG is not OneROM board firmware. The KERNAL selector binary is an input component; use the OneROM CLI and a suitable config to compose a complete board image.

## Optional: build OneROM Windows CLI or Studio packages

These requirements apply only if you want to compile/release the Windows desktop tools themselves. They are not needed when using an existing `onerom.exe` to compose images.

- **Rust stable** and the requested Windows MSVC Rust targets.
- **Visual Studio C++ / MSVC toolchain** and the Windows SDK. Follow the repository’s `docs/SETUP-WINDOWS-BUILD-MACHINE.md` for the exact components required by its current Windows build scripts.
- **LLVM/Clang** for the Windows ARM64 target described by that setup guide.
- **cargo-packager** for Studio installer packaging.

Code signing is release infrastructure and is not needed for local unsigned builds.

## Checklist

### Windows

- [ ] WSL2 with Ubuntu, or Docker Desktop if using the OneROM build container
- [ ] Python 3.12 with pip, `py`, and Tcl/Tk
- [ ] `pyserial==3.5`
- [ ] Nuitka 4.3.5 and a supported Windows C compiler, if rebuilding the HUD executable
- [ ] OneROM CLI available as `onerom` or `onerom.exe`
- [ ] Visual Studio/MSVC and LLVM/Clang only if building Windows CLI/Studio packages

### WSL2 / Ubuntu

- [ ] Git
- [ ] `build-essential` / GNU Make
- [ ] curl, pkg-config, jq
- [ ] libcurl, libzip, and json-c development packages
- [ ] Python 3
- [ ] cc65
- [ ] Arm GNU Toolchain `arm-none-eabi` 15.3.Rel1
- [ ] Rust stable via rustup
- [ ] Lab nightly toolchain only if building OneROM Lab
- [ ] picotool and probe-rs only if their optional conversion/programming/debug features are wanted

### Project data to transfer

- [ ] OneROM and 1541HUD source checkouts, including any local changes and overlays
- [ ] Config files and custom plugin sources
- [ ] Private/licensed ROM payloads and other local build inputs, transferred securely
- [ ] Release manifests and known-good reference images needed for comparison
- [ ] Signing credentials only if release signing is part of the workflow

## Source references

- [OneROM build dependencies](https://github.com/piersfinlayson/one-rom/blob/main/INSTALL.md)
- [OneROM build container](https://github.com/piersfinlayson/one-rom/blob/main/ci/docker/README.md)
- [Pinned Arm toolchain version](https://github.com/piersfinlayson/one-rom/blob/main/ci/arm-toolchain-version)
- [Pinned Lab Rust toolchain](https://github.com/piersfinlayson/one-rom/blob/main/rust/lab/rust-toolchain.toml)
- `1541hud/README.md`
- `1541hud/requirements.txt`
- `1541hud/requirements-build.txt`
- `C64 Configurator/README.md`
- `c64-kernal-selector/README.md`
- `firmware-control/` and `firmware-monitor/` build wrappers and Makefiles

