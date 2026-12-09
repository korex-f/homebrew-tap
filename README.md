# korex-f/homebrew-tap

Homebrew formulae for [qamus](https://github.com/korex-f/qamus), an English↔French dictionary for the terminal. Works on macOS (Apple Silicon and Intel) and Linux (x86_64 and arm64).

```sh
brew install korex-f/tap/qamus
qamus data install en-fr   # the offline dictionary data (about 59 MB download)
qamus run --fr
```

The formula installs the prebuilt binaries from the qamus GitHub releases, with shell completions (bash, zsh, fish) and the man page.

The data pack is CC BY-SA 4.0 (Wiktionary via Kaikki) and CC BY 2.0 FR (Tatoeba); see `qamus --about`. The qamus code is MIT OR Apache-2.0.
