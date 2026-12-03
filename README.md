# sxwebdev Homebrew tap

Formulae for sxwebdev tools. Each formula builds from the release's source
tarball, and pre-built bottles are published for macOS 15 and newer on Apple
Silicon and for Linux x86_64; other platforms build from source, which needs
only the Go toolchain that Homebrew installs on its own.

## Install

```bash
brew trust --tap sxwebdev/tap
brew install sxwebdev/tap/xmigrator
```

Upgrade with `brew upgrade xmigrator`.

| Formula | Description |
| --- | --- |
| [xmigrator](https://github.com/sxwebdev/xmigrator) | Transactional SQL migrations for PostgreSQL and SQLite |

## How a release reaches the tap

1. The release workflow of [sxwebdev/xmigrator](https://github.com/sxwebdev/xmigrator)
   publishes the GitHub release and opens a pull request here from a
   `bump/xmigrator-<version>` branch with the new source `url` and `sha256`.
2. **brew test-bot** (`.github/workflows/tests.yml`) builds and tests the
   formula and builds the bottles.
3. When it passes, **brew pr-pull** (`.github/workflows/publish.yml`) uploads
   the bottles to a `xmigrator-<version>` release of this repository, adds the
   `bottle do` block to the formula and pushes to `master`.

A pull request from any other branch is tested the same way, but its bottles
are published only by running **brew pr-pull** by hand with its number.
