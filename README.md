# korex-f/homebrew-tap

Homebrew formulae for [qamus](https://github.com/korex-f/qamus), an English↔French dictionary for the terminal. Works on macOS (Apple Silicon and Intel) and Linux (x86_64 and arm64).

```sh
brew install korex-f/tap/qamus
qamus data install en-fr   # the offline dictionary data (about 59 MB download)
qamus run --fr
```

The formula installs the prebuilt binaries from the qamus GitHub releases, with shell completions (bash, zsh, fish) and the man page.

The data pack is CC BY-SA 4.0 (Wiktionary via Kaikki) and CC BY 2.0 FR (Tatoeba); see `qamus --about`. The qamus code is MIT OR Apache-2.0.

## Updates

The tap updates itself: `.github/workflows/update.yml` checks for a new qamus release every 6 hours, points the formula at it (URLs and sha256 from the release's `SHA256SUMS`, via `.github/scripts/bump.py`), runs `brew audit --strict`, `brew install` and `brew test`, and commits only if they pass. To update right away, run the workflow by hand (Actions → Update qamus → Run workflow, or `gh workflow run update.yml -R korex-f/homebrew-tap`).
