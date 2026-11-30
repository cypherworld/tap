# cypherworld/tap

Homebrew tap for SevenZ and macOS apps.

## Tap Setup

```bash
brew tap cypherworld/tap https://github.com/cypherworld/tap
brew trust cypherworld/tap
```

## Available Apps

| App | Cask | Platform | Source | Summary |
| --- | --- | --- | --- | --- |
| **SevenZ** | `sevenz` | macOS 14+ (Apple Silicon / `arm64`) | [cypherworld/SevenZ](https://github.com/cypherworld/SevenZ) | Native pure-Rust AppKit archive manager for `.7z`, `.rar`, `.zip`, and `.tar.*` archives |

### SevenZ (`cypherworld/tap/sevenz`)

**SevenZ** ([source code](https://github.com/cypherworld/SevenZ)) is a native pure-Rust macOS AppKit archive manager built around a safe-Rust port of [7-Zip 26.06](https://www.7-zip.org/) core primitives.

- **Supported Formats**:
  - `.7z` (create, browse, test, extract; LZMA2, LZMA, Copy/Store, solid archives, BCJ/BCJ2/Delta filters)
  - `.rar` / `.r00` (RAR 1.3–4.x read/extract; RAR5 read/extract/create)
  - `.zip`, `.tar`, `.tar.gz`/`.tgz`, `.tar.bz2`/`.tbz2`, `.tar.xz`/`.txz`, `.gz`, `.bz2`, and `.xz`
- **Security & Integrity**: AES-256 encryption with optional file-name header encryption, archive integrity verification (`Test Integrity`), path-traversal/symlink escape protection, and explicit overwrite confirmation when extracting into non-empty directories.
- **Native macOS Experience**:
  - Three switchable interface themes (**Native macOS** `⌘1`, **Ribbon Pro** `⌘2`, **Classic** `⌘3`)
  - Folder sidebar, multi-column entry browser, live search, and drag-and-drop archive opening/creation
  - Finder integration: `Open With…`, Finder `Services` (`Extract with SevenZ`, `Compress with SevenZ…`, `Inspect in SevenZ`), and `Reveal in Finder` (`⌥⌘R`)
- **Credits**: Based on [7-Zip](https://www.7-zip.org/) by **Igor Pavlov** and the original 7-Zip and Rust ecosystem authors.

#### Install

```bash
brew install --cask cypherworld/tap/sevenz
```

> **Note:** SevenZ releases are currently ad-hoc signed rather than Apple-notarized. If macOS Gatekeeper blocks first launch, install with:
>
> ```bash
> brew install --cask --no-quarantine cypherworld/tap/sevenz
> ```
