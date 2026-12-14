# Homebrew tap

[Suzuri](https://github.com/harrywang/suzuri) is a live-preview Markdown editor for research writing, built on Zed.

```sh
brew install --cask harrywang/tap/suzuri
```

This installs `Suzuri.app` and the `suzuri` command. Suzuri updates itself from GitHub releases, so `brew upgrade` leaves it alone unless you pass `--greedy`.

The cask follows new releases automatically: `.github/workflows/update-cask.yml` checks for one every six hours.

Bugs in Suzuri itself go to [harrywang/suzuri](https://github.com/harrywang/suzuri/issues).
