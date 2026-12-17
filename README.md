# SpreadPaper Homebrew tap

Homebrew tap for [SpreadPaper](https://github.com/spreadpaper/SpreadPaper), the macOS app that spreads wallpapers across multiple displays.

```bash
brew install --cask spreadpaper/tap/spreadpaper
```

`brew upgrade` keeps it current. SpreadPaper is not notarised, so macOS asks for approval on the first launch. The [SpreadPaper README](https://github.com/spreadpaper/SpreadPaper#-download--installation) explains the steps.

## How the cask stays current

`.github/workflows/update.yml` points the cask at the latest SpreadPaper release every six hours. The SpreadPaper release workflow also triggers it right after a release when its GitHub App is configured there.
