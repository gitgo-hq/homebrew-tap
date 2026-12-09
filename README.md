# GitGo Homebrew tap

**Self-maintaining APIs. Verified upgrade PRs before prod breaks.**

```sh
brew install gitgo-hq/tap/gitgo
```

Installs `gitgo` and `gitgo-mcp` for macOS and Linux (arm64 and x86_64) from the prebuilt archives of the latest [gitgo-hq/gitgo](https://github.com/gitgo-hq/gitgo) release.

`Formula/gitgo.rb` is copied from that release by [`.github/workflows/sync.yml`](.github/workflows/sync.yml), which checks each SHA-256 in the formula against the `.sha256` file published next to the archive. Source, build workflow and license (Apache-2.0) are in [gitgo-hq/gitgo](https://github.com/gitgo-hq/gitgo).

Upgrade with `brew upgrade gitgo`.
