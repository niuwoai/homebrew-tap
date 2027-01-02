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
| `willdeep-cli` | Formula | `0.218.0-rc4` |
| `willdeep-desktop` | Cask | `0.198.4` |
| `qpic` | Cask | `2.2.1-rc5` |
| `timebill` | Cask | `1.0.30-rc37` |
| `qeditor` | Cask | `2.3.0-rc18` |
| `gitwise` | Cask | `2.12.0-rc4` |
| `qmarkview` | Cask | `1.8.0-rc6` |
| `qecho` | Cask | `2.6.0` |
| `qmailmate` | Cask | `5.5.0-rc4` |
| [`museterm`](https://museterm.app/) | Cask | `1.280.0` |
| `bearcleaner` | Cask | `1.100.0-rc3` |

VeilLink is intentionally excluded.

## Updating

Each definition pins an immutable versioned URL and SHA-256. Run checks against the updated tap installed by Homebrew.

```bash
brew audit --strict --online --cask niuwoai/tap/willdeep-desktop
brew audit --strict --online --formula niuwoai/tap/willdeep-cli
brew style Formula/willdeep-cli.rb Casks/*.rb
```

The CI workflow audits the CLI and eight desktop casks online. A newer upstream release is advisory only for a cask identical to the event base, when it is the only issue and `brew livecheck` independently confirms the update. The first push of a branch uses its merge base with the default branch. A single curl (28) timeout with zero bytes received retries the affected cask's full strict online audit at most twice. Persistent timeouts, mixed errors, missing evidence and version mismatches in changed casks block the build. Run **Audit Homebrew packages** manually to enforce every version check, including updates to unchanged casks.

Do not point a definition at a mutable `latest` URL.

QTerm is now MuseTerm. The old cask is removed; Homebrew uses `cask_renames.json` to migrate `qterm` to `museterm`. Existing installations can run `brew update` followed by `brew upgrade --cask museterm`.
