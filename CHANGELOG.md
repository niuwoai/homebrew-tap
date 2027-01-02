# Changelog

## [WillDeep CLI 0.218.0-rc4] - 2027-01-03

### Changed
- Update `willdeep-cli` to the [0.218.0-rc4 universal macOS archive](https://github.com/niuwoai/willdeep-cli/releases/tag/v0.218.0-rc4) for Apple silicon and Intel.
- Preserve the release candidate suffix in Homebrew so a later stable version is recognized as an upgrade.

## [WillDeep CLI 0.212.0] - 2027-01-01

### Changed
- Update `willdeep-cli` to the [0.212.0 universal macOS archive](https://github.com/niuwoai/willdeep-cli/releases/tag/v0.212.0) for Apple silicon and Intel.

## [WillDeep CLI 0.211.0] - 2026-12-31

### Changed
- Update `willdeep-cli` to the [0.211.0 universal macOS archive](https://github.com/niuwoai/willdeep-cli/releases/tag/v0.211.0) for Apple silicon and Intel.

## [WillDeep CLI 0.206.0] - 2026-12-29

### Changed
- Update `willdeep-cli` to the [0.206.0 universal macOS archive](https://github.com/niuwoai/willdeep-cli/releases/tag/v0.206.0) from commit `668d1fa8`, with Magpie plugin support and AI planning for GitHub issue batches.

## [MuseTerm 1.280.0 homepage] - 2026-12-29

### Changed
- Link to the [MuseTerm website](https://museterm.app/) from the cask and installation table. The download and checksum are unchanged.

## [WillDeep CLI 0.204.0] - 2026-12-29

### Changed
- Update `willdeep-cli` to the [0.204.0 universal macOS archive](https://github.com/niuwoai/willdeep-cli/releases/tag/v0.204.0) for Apple silicon and Intel.

## [WillDeep CLI and Desktop 0.198.4] - 2026-12-22

### Changed
- Update `willdeep-cli` to the [0.198.4 universal macOS archive](https://github.com/niuwoai/willdeep-cli/releases/tag/v0.198.4).
- Update `willdeep-desktop` to the signed and notarized 0.198.4 DMG. The app and bundled Runtime support Apple silicon and Intel.

## [WillDeep CLI and Desktop 0.198.3] - 2026-12-22

### Changed
- Update `willdeep-cli` to the [0.198.3 macOS universal archive](https://github.com/niuwoai/willdeep-cli/releases/tag/v0.198.3). Both slices contain release commit `51b18163`. The SHA-256 matches the npm install manifest. The formula now reports the Apache-2.0 license declared by this release.
- Update `willdeep-desktop` to the [signed and notarized 0.198.3 DMG](https://img.niuwoai.com/mac-apps/WillDeep-Desktop-0.198.3-macOS-universal.dmg). The app and its bundled Runtime both support Apple silicon and Intel.

### Fixed
- Let Homebrew infer `0.198.3` from the pinned CLI archive URL. Declaring the same version twice fails the strict formula audit.

## [willdeep CLI 0.196.0-rc1] - 2026-12-17

### Changed
- Update `willdeep-cli` to the [0.196.0-rc1 macOS universal archive](https://github.com/niuwoai/willdeep-cli/releases/tag/v0.196.0-rc1). The release adds configurable attachment shortcuts (default `Ctrl+K`), improves prompt queue prioritization and bounded truncation recovery, and embeds commit `2192de72` across both `arm64` and `x86_64` slices with matching npm install manifest SHA-256.

## [willdeep CLI 0.195.0-rc2] - 2026-12-17

### Changed
- Update `willdeep-cli` to the [0.195.0-rc2 macOS universal archive](https://github.com/niuwoai/willdeep-cli/releases/tag/v0.195.0-rc2). The release adds a direct Automations entry in Settings and bundles Video Studio `0.63.0-rc1`.

## [willdeep CLI 0.195.0-rc1] - 2026-12-17

### Changed
- Update `willdeep-cli` to the [0.195.0-rc1 macOS universal archive](https://github.com/niuwoai/willdeep-cli/releases/tag/v0.195.0-rc1). The SHA-256 matches the npm install manifest. Both Intel and Apple silicon slices contain the release commit `869a8e39`.

### Fixed
- Run the existing desktop cask audit against `willdeep-desktop` after the rename.
- Compare a new branch with its merge base on the first push, when GitHub has no previous commit to supply.
- Retry the affected cask's full audit up to twice for an isolated zero-byte curl timeout. A persistent timeout or any additional error still fails the job.
- Use the macOS 26 Intel runner after two ARM64 jobs expired without starting. Report newer upstream releases of unchanged casks as warnings only when `brew livecheck` independently confirms both versions. Changed packages and all other audit failures still block the build.

## [QMailMate 5.5.0-rc4] - 2026-12-03

### Fixed
- Align the `qmailmate` cask with the official stable-channel appcast. Pin the SHA-256 of the notarized, versioned universal DMG (Build 124).

## [willdeep CLI 0.163.0-rc2] - 2026-11-27

### Changed
- Update `willdeep-cli` to the official macOS universal archive for 0.163.0-rc2. Pin the GitHub Release SHA-256 and synchronize the package overview.

## [willdeep CLI 0.154.0-rc2] - 2026-11-19

### Changed
- Update willdeep-cli to the official 0.154.0-rc2 macOS universal archive. The independently downloaded archive matches the GitHub SHA-256, contains arm64 and x86_64 slices, and reports the target version on the local host.
- All 10 release workflow jobs passed. The npm package manifest matches all three official archives, and an isolated untagged npm installation reports 0.154.0-rc2.
- Synchronize the package overview and retain the immutable versioned URL.

## [BearCleaner 1.100.0-rc3] - 2026-11-17

### Fixed
- Update bearcleaner to the signed and notarized 1.100.0-rc3 universal DMG (Build 196), keeping cleaner landing information pills complete on one line at narrow window widths.
- Pin the immutable versioned download and verified SHA-256, and synchronize the package overview.

## [BearCleaner 1.100.0-rc2] - 2026-11-17

### Fixed
- Update bearcleaner to the signed and notarized 1.100.0-rc2 universal DMG (Build 195), fixing compact directory results and permission verification after returning from system settings.
- Pin the immutable versioned download and verified SHA-256, and synchronize the package overview.

## [WillDeep CLI 0.149.0-rc12] - 2026-11-17

### Changed
- Update willdeep-cli to the verified official 0.149.0-rc12 macOS universal archive. Its SHA-256 matches the public release asset, both arm64 and x86_64 report the target version, and the embedded build commit is 1e0b18ab7ee8769ca524862d09e53de6063cbafb. All 10 release workflow jobs passed.
- Synchronize the CLI version in the package overview.

## [WillDeep macOS 1.428.0-rc5] - 2026-11-16

### Changed
- Update willdeep to the verified signed and notarized 1.428.0-rc5 universal DMG (Build 948), with its immutable versioned URL and SHA-256 matching the GitHub Release asset.
- Synchronize the macOS version in the package overview.

## [WillDeep CLI 0.149.0-rc2] - 2026-11-16

### Changed
- Update willdeep-cli to the verified official 0.149.0-rc2 macOS universal archive. Its SHA-256 matches the GitHub Release digest, both arm64 and x86_64 report the target version, and all 10 release workflow jobs passed.
- Synchronize the CLI version in the package overview.

## [WillDeep CLI 0.147.0-rc3] - 2026-11-07

### Changed
- Update willdeep-cli to the verified official 0.147.0-rc3 macOS universal archive, containing x86_64 and arm64. The archive SHA-256 matches the GitHub Release digest, and all 12 release workflow jobs passed.

## [CI 0.0.0-rc2] - 2026-11-05

### Fixed
- Explicitly trust the checked-out niuwoai/tap on ephemeral CI runners before loading formulae and casks, preserving strict online audit and style checks under Homebrew's tap trust requirement.

## [WillDeep CLI 0.143.0-rc7] - 2026-11-05

### Changed
- Update willdeep-cli to the verified official macOS universal archive for 0.143.0-rc7, containing both x86_64 and arm64; verify the GitHub asset SHA-256 and preserve existing installation backups.

## [CI 0.0.0-rc1] - 2026-10-29

### Fixed
- Authenticate Homebrew audit requests using the read-only GitHub Actions token to avoid anonymous API rate limits.

## [MuseTerm 1.256.0-rc2] - 2026-10-29

### Changed
- Replace the qterm cask with museterm, using the signed and notarized MuseTerm DMG and its SHA-256.
- Add the qterm-to-museterm rename mapping to preserve Homebrew upgrades.
