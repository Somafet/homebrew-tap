# Homebrew tap for QNotch

[QNotch](https://qnot.ch) puts music, system stats, files, clipboard history, and coding agents in the wings beside your Mac's notch.

```sh
brew install --cask somafet/tap/qnotch
```

Apple silicon and macOS 13 or newer. The app is signed with a Developer ID and notarized by Apple, so it opens without a warning.

QNotch updates itself (Settings, About), so `brew upgrade` leaves it alone unless you add `--greedy`. Remove it with `brew uninstall --cask qnotch`; add `--zap` to delete its settings and data too.

`Casks/qnotch.rb` is updated by the [QNotch release workflow](https://github.com/Somafet/qnotch/blob/main/docs/releases.md#homebrew) after each stable Mac release. Report problems in the [QNotch repository](https://github.com/Somafet/qnotch/issues).
