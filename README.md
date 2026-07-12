# PixelVault Homebrew Tap

Homebrew tap for [PixelVault](https://pixelvault.dev) apps.

## PixelVault Desktop

A macOS/Linux menu-bar app: copy an image, paste a hosted URL — for feeding
screenshots to cloud coding agents (Codex cloud, Claude Code on the web, Cursor,
Daytona/e2b sandboxes). Free & open source — <https://github.com/pixelvault-dev/desktop>.

```sh
brew install --cask pixelvault-dev/tap/pixelvault
```

> **Not yet notarized.** On first launch, right-click PixelVault in
> `/Applications` → **Open** (or `xattr -dr com.apple.quarantine "/Applications/PixelVault.app"`).

To update:

```sh
brew upgrade --cask pixelvault
```

## License

The cask definitions here are provided under the MIT license. The apps they
install carry their own licenses.
