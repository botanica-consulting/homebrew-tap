# Botanica Homebrew tap

Homebrew formulas for [Botanica Software Labs](https://botanica.consulting) tools.

## Usage

```sh
brew install botanica-consulting/tap/<formula>
```

Homebrew expands `botanica-consulting/tap` to this repository (`homebrew-tap`). You can
also tap it once — `brew tap botanica-consulting/tap` — and then `brew install <formula>`.

## Formulas

### `sod` — Secure-Enclave SSH

[`sod`](https://github.com/botanica-consulting/sod) is a Secure-Enclave-backed SSH agent
and keygen for macOS — Touch ID gates every signature. The installed binary is `sd`.

```sh
brew install botanica-consulting/tap/sod
```

It **builds from source**, so it needs a Swift toolchain — the Xcode **Command Line
Tools** (`xcode-select --install`), not the full Xcode app. Prefer no toolchain? Grab the
prebuilt, notarized `.pkg` from
[Releases](https://github.com/botanica-consulting/sod/releases). Before `v0.1.0` is
tagged, build the main branch: `brew install --HEAD botanica-consulting/tap/sod`.

After installing, run `sd install` to set up the login agent and `sd doctor` to verify.

## Notes

- Formulas here are published automatically by each tool's release workflow on a tagged
  release.
- While a tool's source repository is private, `brew install` only works for accounts
  with access to it (a source build has to clone the repo). Public installs require the
  source repo to be public.
