# homebrew-tap

Homebrew tap for [Lectern](https://github.com/stegra05/Lectern).

```sh
brew install --cask stegra05/tap/lectern
```

Lectern is not yet notarized with Apple. Homebrew quarantines downloads by
default, so either install with `--no-quarantine` or clear the flag after
installing:

```sh
xattr -cr /Applications/Lectern.app
```
