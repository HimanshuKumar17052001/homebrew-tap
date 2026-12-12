# HimanshuKumar17052001/tap

Homebrew casks by [HimanshuKumar17052001](https://github.com/HimanshuKumar17052001).

## Localhost Control Center

A native macOS app that lives in the notch and shows what is silently wrong on your machine: ports, containers, long commands, kubectl contexts and AWS credentials. Source, documentation and issues are in [localhost-control-center](https://github.com/HimanshuKumar17052001/localhost-control-center).

```sh
brew install --cask HimanshuKumar17052001/tap/localhost-control-center
```

Installing by the full name trusts only this cask, not the whole tap (see Homebrew's [Tap Trust](https://docs.brew.sh/Tap-Trust)).

The app is signed ad hoc and not notarized, because the project has no Apple Developer ID. Homebrew keeps the download quarantined, so macOS blocks the first launch: open the app once, then click **Open Anyway** in **System Settings > Privacy & Security**. The project's README explains this, and how to check a download's build provenance with `gh attestation verify`.

| Command | What it does |
| --- | --- |
| `brew upgrade --cask localhost-control-center` | Updates the app |
| `brew uninstall --cask localhost-control-center` | Removes the app |
| `brew uninstall --zap --cask localhost-control-center` | Also removes its settings and its Application Support folder |

## License

[MIT](LICENSE)
