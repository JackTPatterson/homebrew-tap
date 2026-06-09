# JackTPatterson/homebrew-tap

Homebrew tap for [Cratebar](https://github.com/JackTPatterson/cratebar) and other tools.

## Install Cratebar

```sh
brew tap JackTPatterson/tap
brew install --cask cratebar
```

This installs the **Cratebar.app** menu bar app and its dependencies
(`yt-dlp`, `ffmpeg`).

> Cratebar is ad-hoc signed (not notarized). On first launch, right-click the
> app → **Open**, or run:
> `xattr -dr com.apple.quarantine /Applications/Cratebar.app`

## Update

```sh
brew update
brew upgrade --cask cratebar
```

## Uninstall

```sh
brew uninstall --cask cratebar
brew untap JackTPatterson/tap
```
