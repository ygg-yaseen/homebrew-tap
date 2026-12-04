# Homebrew tap

```bash
brew tap ygg-yaseen/tap git@github.com:ygg-yaseen/homebrew-tap.git
brew trust --formula ygg-yaseen/tap/shift-scheduler   # Homebrew asks you to trust third-party formulas once
brew install shift-scheduler
brew services start shift-scheduler
```

Both this repo and `ygg-yaseen/shift-scheduler` are private, so installing needs a GitHub account with access
and SSH set up for GitHub.

## Releasing a new version

1. In `shift-scheduler`, bump `version` in `package.json`, commit, then `git tag -a vX.Y.Z -m vX.Y.Z && git push origin main vX.Y.Z`.
2. Here, update `tag` and `revision` (`git rev-parse vX.Y.Z^{commit}`) in `Formula/shift-scheduler.rb`, commit and push.
3. Users run `brew update && brew upgrade shift-scheduler`.
