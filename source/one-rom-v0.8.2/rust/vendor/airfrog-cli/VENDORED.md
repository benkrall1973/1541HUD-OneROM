# Vendored Airfrog CLI

This directory contains the published `airfrog-cli` 0.1.0 crate from
`https://github.com/piersfinlayson/airfrog-v2`, source revision
`c8f04bd8ce57fc682dac87f9364ce358a8606709` (`rust/airfrog-cli`).

The functional changes are raising its `zip` dependency from 8.2 to 9.5 and
handling the fallible ZIP entry-name API introduced in zip 9. The upstream
range selected vulnerable `zip` 8.6.0 in the v0.8.2 lockfile; 9.5.0 is already
used by OneROM's firmware crate and includes the security fixes for the
reported advisories. This local crate override keeps Airfrog's recovery
support enabled while removing the vulnerable resolution.

The crate is MIT licensed. See `LICENSE` for the upstream copyright and terms.
