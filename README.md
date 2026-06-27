# homebrew-tap

Homebrew tap for [**sod**](https://github.com/botanica-consulting/sod) — a
Secure-Enclave-backed SSH agent + keygen for macOS, with Touch ID on every signature.
The installed binary is `sd`.

```sh
brew install botanica-consulting/tap/sod
```

The formula **builds from source**, so it needs a Swift toolchain — the Xcode **Command
Line Tools** (`xcode-select --install`), not the full Xcode app. If you'd rather not
build, grab the prebuilt, notarized `.pkg` from
[Releases](https://github.com/botanica-consulting/sod/releases) instead.

Tagged releases land here automatically (the sod repo's release workflow renders and
pushes `Formula/sod.rb` for each tag). Before `v0.1.0` is tagged, build the main branch:

```sh
brew install --HEAD botanica-consulting/tap/sod
```

> While the `sod` repository is private, `brew install` only works for accounts with
> access to it (a source build has to clone the repo). Public, frictionless installs
> require the `sod` repo to be public.

After installing, run `sd install` once to set up the login agent, and `sd doctor` to
check your setup. See the [sod README](https://github.com/botanica-consulting/sod) for
the full guide.
