# niuwoai Homebrew Tap

Homebrew formulas and casks for WillDeep and related macOS applications.

## Install

```bash
brew tap niuwoai/tap
brew install niuwoai/tap/willdeep-cli
brew install --cask niuwoai/tap/willdeep-desktop
brew install --cask niuwoai/tap/qpic
brew install --cask niuwoai/tap/museterm
```

If another local `willdeep` binary appears earlier in `PATH`, use `brew --prefix willdeep-cli` or place Homebrew's `bin` directory earlier in `PATH`.

The GUI applications are distributed as signed and notarized upstream DMG files. The CLI is distributed as the universal macOS archive from the WillDeep Rust release.

## Available packages

| Package | Type | Current version |
| --- | --- | --- |
| `willdeep-cli` | Formula | `0.195.0-rc1` |
| `willdeep-desktop` | Cask | `0.188.3-rc1` |
| `qpic` | Cask | `2.2.1-rc5` |
| `timebill` | Cask | `1.0.30-rc37` |
| `qeditor` | Cask | `2.3.0-rc18` |
| `gitwise` | Cask | `2.12.0-rc4` |
| `qmarkview` | Cask | `1.8.0-rc6` |
| `qecho` | Cask | `2.6.0` |
| `qmailmate` | Cask | `5.5.0-rc4` |
| `museterm` | Cask | `1.256.0-rc2` |
| `bearcleaner` | Cask | `1.100.0-rc3` |

VeilLink is intentionally excluded.

## Updating

Each definition pins an immutable versioned URL and SHA-256. When a release is published, update the matching definition and run:

```bash
brew update
brew audit --new --cask Casks/willdeep-desktop.rb
brew audit --new --formula Formula/willdeep-cli.rb
brew style --fix Casks/willdeep-desktop.rb Formula/willdeep-cli.rb
```

Do not point a definition at a mutable `latest` URL.

QTerm is now MuseTerm. The old cask is removed; Homebrew uses `cask_renames.json` to migrate `qterm` to `museterm`. Existing installations can run `brew update` followed by `brew upgrade --cask museterm`.
