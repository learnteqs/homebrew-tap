# Learnteq Homebrew tap

Homebrew casks for open-source tools from [Learnteq Solutions](https://learnteq.com).

| Cask | What it is |
|---|---|
| `conformica` | [Conformica](https://learnteqs.github.io/conformica/), a local-first conformance lab for SCORM 1.2 and SCORM 2004 e-learning packages (macOS, Apple Silicon and Intel). |

## Install

```bash
brew install --cask learnteqs/tap/conformica
```

Since Homebrew 6.0, packages from taps outside Homebrew's own must be trusted before they run. Installing with the full name, as above, trusts only this cask. To trust it on its own beforehand, or every cask in this tap:

```bash
brew trust --cask learnteqs/tap/conformica   # just this cask
brew tap learnteqs/tap && brew trust learnteqs/tap   # the whole tap
```

See Homebrew's [Tap Trust](https://docs.brew.sh/Tap-Trust) page for what trusting a tap allows.

## Before you open it

Conformica is in **alpha**: the published build is a pre-release ahead of `v0.1.0`, and the Mac app is **not signed or notarized**. macOS blocks it the first time you open it. To allow it, open **System Settings → Privacy & Security**, click **Open Anyway**, then open Conformica again.

This tap follows the newest published Conformica release, pre-releases included.

## Update and remove

```bash
brew upgrade --cask conformica
brew uninstall --cask conformica          # keeps your settings
brew uninstall --zap --cask conformica    # also removes its settings and caches
```

## Problems

Report problems with Conformica itself in [learnteqs/conformica](https://github.com/learnteqs/conformica/issues), and problems with installing it through Homebrew in this repository's issues.
