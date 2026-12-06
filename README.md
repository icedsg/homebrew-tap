# Homebrew tap

Casks for our Mac apps. Both are Developer ID signed and notarized by Apple.

```sh
brew install --cask icedsg/tap/zofle
brew install --cask icedsg/tap/pilotbase
```

| Cask | App | Download |
|---|---|---|
| `zofle` | Zofle, disk cleanup and file finder | https://zofle.com/ |
| `pilotbase` | Pilotbase, database client | https://pilotbase.pro/ |

## New release

Change `version` and `sha256` in the cask (Pilotbase: one sha256 per arch, from the GitHub release assets), then
check it:

```sh
brew audit --cask --strict icedsg/tap/<cask>
brew install --cask --appdir=/tmp/brewtest icedsg/tap/<cask>
```
