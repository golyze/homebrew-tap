# golyze/homebrew-tap

[Homebrew](https://brew.sh) formula for [golyze](https://github.com/golyze/golyze), a Go linter for AI agents, with which a repository adopts analyzers gradually and then moves them into `go test`.

```sh
brew install golyze/tap/golyze
```

golyze needs the `go` command, which the formula does not install.

## Updates

The [Update](.github/workflows/update.yaml) workflow takes a new release into the formula. golyze's [Homebrew](https://github.com/golyze/golyze/blob/main/.github/workflows/homebrew.yaml) workflow starts it after each release, and again after a failure. Its own schedule is a fallback that can take a day: GitHub skips most runs of it. The workflow verifies that golyze's own workflow built the files, installs and tests them on macOS and Linux, and commits the formula. Do not edit `Formula/golyze.rb` by hand; change [`scripts/update.sh`](scripts/update.sh), which writes it.

GitHub turns off the schedule of a public repository that has had no activity for 60 days. Turn it on again on the Actions tab, or with `gh workflow enable update.yaml`.
