# Flobro Homebrew tap

Homebrew cask for [Flobro](https://flobro.app), the floating browser window for Mac and Windows.

## Install

```bash
brew install --cask flobro/tap/flobro
```

Upgrade along with everything else via `brew upgrade`, or remove with `brew uninstall --cask flobro`. Add `--zap` to also remove settings and caches.

## How this tap stays current

A [daily workflow](.github/workflows/bump.yml) checks the latest [flobro-app release](https://github.com/flobro/flobro-app/releases), downloads the universal .dmg, recomputes the sha256 and commits the bump. No manual steps after publishing a release.

The .dmg is signed and notarized with an Apple Developer ID; see the [code signing policy](https://github.com/flobro/flobro-app#code-signing-policy).

## License

MIT. See [LICENSE](LICENSE).
