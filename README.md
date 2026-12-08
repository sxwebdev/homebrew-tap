# sxwebdev Homebrew tap

Formulae for sxwebdev tools. trongrid-proxy and evm-proxy install the
pre-built binaries of their GitHub releases (macOS and Linux, arm64 and x86_64),
so they never need Go. xmigrator builds from the release's source tarball, with
bottles for macOS 15 and newer on Apple Silicon and for Linux x86_64; other
platforms build from source, which needs only the Go toolchain that Homebrew
installs on its own.

## Install

```bash
brew trust --tap sxwebdev/tap
brew install sxwebdev/tap/xmigrator
brew install sxwebdev/tap/trongrid-proxy
brew install sxwebdev/tap/evm-proxy
```

Upgrade with `brew upgrade <formula>`.

| Formula | Description |
| --- | --- |
| [xmigrator](https://github.com/sxwebdev/xmigrator) | Transactional SQL migrations for PostgreSQL and SQLite |
| [trongrid-proxy](https://github.com/sxwebdev/trongrid-proxy) | Any TronGrid request, with API key rotation |
| [evm-proxy](https://github.com/sxwebdev/evm-proxy) | JSON-RPC to EVM chains through your own endpoints, with failover |

## How a release reaches the tap

1. The release workflow of the tool's repository publishes the GitHub release
   and opens a pull request here from a `bump/<formula>-<version>` branch with
   the new `url` and `sha256` (of the source tarball for xmigrator, of the
   release archives for trongrid-proxy and evm-proxy).
2. **brew test-bot** (`.github/workflows/tests.yml`) builds and tests the
   formula and builds the bottles.
3. When it passes, **brew pr-pull** (`.github/workflows/publish.yml`) uploads
   the bottles to a `<formula>-<version>` release of this repository, adds the
   `bottle do` block to the formula and pushes to `master`.

A pull request from any other branch is tested the same way, but its bottles
are published only by running **brew pr-pull** by hand with its number.
