# Homebrew tap

Homebrew formulas for [ygg-yaseen](https://github.com/ygg-yaseen)'s projects.

```bash
brew tap ygg-yaseen/tap
```

Homebrew asks you to trust third-party formulas once before it will load them (`brew trust --formula ...`, shown below).

## Formulas

| Formula | What it is |
|---|---|
| [`shift-widget`](https://github.com/ygg-yaseen/shift-widget) | macOS menu bar app: 8-hour shift countdown, checkout time and leave hours, in IST |
| [`shift-scheduler`](https://github.com/ygg-yaseen/shift-scheduler) | 24/7 employee shift scheduler with teams, roles and two-step verification |

### shift-widget

```bash
brew trust --formula ygg-yaseen/tap/shift-widget
brew install shift-widget
shift-widget                      # opens it in the menu bar
brew services start shift-widget  # optional: start at login
```

Built from source on install, so it needs the Xcode Command Line Tools (`xcode-select --install`).

### shift-scheduler

```bash
brew trust --formula ygg-yaseen/tap/shift-scheduler
brew install shift-scheduler
brew services start shift-scheduler
```

This formula downloads its source over SSH, so it needs SSH set up for GitHub.

## Releasing a new version

### shift-widget

1. In `shift-widget`, bump the version in `Info.plist`, commit, then
   `git tag -a vX.Y.Z -m vX.Y.Z && git push origin main vX.Y.Z` and `gh release create vX.Y.Z`.
2. Here, update `url` and `sha256` in `Formula/shift-widget.rb`. Get the checksum with
   `curl -sL https://github.com/ygg-yaseen/shift-widget/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256`.
   Commit and push.
3. Users run `brew update && brew upgrade shift-widget`.

### shift-scheduler

1. In `shift-scheduler`, bump `version` in `package.json`, commit, then `git tag -a vX.Y.Z -m vX.Y.Z && git push origin main vX.Y.Z`.
2. Here, update `tag` and `revision` (`git rev-parse vX.Y.Z^{commit}`) in `Formula/shift-scheduler.rb`, commit and push.
3. Users run `brew update && brew upgrade shift-scheduler`.
