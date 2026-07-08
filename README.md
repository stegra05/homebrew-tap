# homebrew-tap

Homebrew tap for [Lectern](https://github.com/stegra05/Lectern).

```sh
brew tap stegra05/tap
brew trust stegra05/tap      # Homebrew 6+ requires trusting third-party taps
brew install --cask lectern
```

Lectern is not yet notarized with Apple. If macOS reports the app as damaged,
clear the quarantine flag:

```sh
xattr -cr /Applications/Lectern.app
```
