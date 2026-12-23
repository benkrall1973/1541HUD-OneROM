# ChatGPT desktop handoff

Use this guide to start work in a fresh ChatGPT desktop/Codex session on the
public 1541HUD-OneROM repository. The repository is the project source of truth;
old chat history is optional context.

## Set up the new computer

1. Install ChatGPT desktop and sign in to the account you use for Codex.
2. Clone this repository and check out the maintained branch:

   ```powershell
   git clone --branch v8.2 https://github.com/benkrall1973/1541HUD-OneROM.git
   ```

3. Open the cloned folder as a Codex project in ChatGPT desktop.
4. Start a new chat from that project.

## First-read order

1. [`README.md`](../README.md) — system overview, current public image choices,
   and safe starting steps.
2. [`docs/DEVELOPMENT-COMPUTER-SETUP.md`](DEVELOPMENT-COMPUTER-SETUP.md) —
   tools and build prerequisites for the new computer.
3. [`docs/PUBLIC_FIRE24G_RELEASES.md`](PUBLIC_FIRE24G_RELEASES.md) — current
   public image downloads, hashes, and test status.
4. [`docs/VALIDATION_MATRIX.md`](VALIDATION_MATRIX.md) — verified behavior and
   explicit limits of the available evidence.
5. Use [`docs/README.md`](README.md) to find task-specific build, wiring,
   qualification, and historical records.

## Working rules

- Treat checked-in files and release records as the source of truth. Do not
  infer that a candidate build or programming readback passed hardware testing.
- Keep licensed ROM inputs and private derived images out of this public
  repository. The private repository is a separate project with its own access
  and handling rules.
- Before changing or flashing hardware, verify the board role, exact image,
  checksum, wiring, and package-specific instructions. UB3 Control and UB4
  Monitor images are not interchangeable.
- Keep project changes on the `v8.2` line unless the owner explicitly chooses
  another branch or release plan.

## Starter prompt

```text
Continue work in this repository. First inspect the current branch and working
tree, then read README.md, docs/PUBLIC_FIRE24G_RELEASES.md, and
docs/VALIDATION_MATRIX.md. Treat repository records as authoritative and keep
private ROM material out of this public repo. Before changing files, summarize
the current documented state and the exact files relevant to my request.
```
