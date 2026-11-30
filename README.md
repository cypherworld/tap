# cypherworld/tap

Homebrew tap for SevenZ and macOS apps.

## Install SevenZ

```bash
brew tap cypherworld/tap https://github.com/cypherworld/tap
brew install --cask cypherworld/tap/sevenz
```

> **Note:** SevenZ releases are currently ad-hoc signed rather than Apple-notarized. If macOS Gatekeeper blocks first launch, install with:
>
> ```bash
> brew install --cask --no-quarantine cypherworld/tap/sevenz
> ```
