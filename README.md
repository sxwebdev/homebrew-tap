# sxwebdev Homebrew tap

Formulae for sxwebdev tools. Every formula installs the pre-built binary of
its GitHub release (macOS and Linux, arm64 and x86_64), so none of them needs Go.

## Install

```bash
brew trust --tap sxwebdev/tap
brew install sxwebdev/tap/xmigrator
brew install sxwebdev/tap/trongrid-proxy
brew install sxwebdev/tap/evm-proxy
brew install sxwebdev/tap/skills
```

`skills` is also the name of a formula in homebrew/core (skills.sh, another
tool): install this one by its full name, `sxwebdev/tap/skills`.

Upgrade with `brew upgrade <formula>`.

| Formula | Description |
| --- | --- |
| [xmigrator](https://github.com/sxwebdev/xmigrator) | Transactional SQL migrations for PostgreSQL and SQLite |
| [trongrid-proxy](https://github.com/sxwebdev/trongrid-proxy) | Any TronGrid request, with API key rotation |
| [evm-proxy](https://github.com/sxwebdev/evm-proxy) | JSON-RPC to EVM chains through your own endpoints, with failover |
| [skills](https://github.com/sxwebdev/skills) | Manage AI agent skills from Git repositories and local paths |

## How a release reaches the tap

1. The release workflow of the tool's repository publishes the GitHub release
   and opens a pull request here from a `bump/<formula>-<version>` branch with
   the `url` and `sha256` of the new release archives.
2. **brew test-bot** (`.github/workflows/tests.yml`) builds and tests the
   formula and builds the bottles.
3. When it passes, **brew pr-pull** (`.github/workflows/publish.yml`) uploads
   the bottles to a `<formula>-<version>` release of this repository, adds the
   `bottle do` block to the formula and pushes to `master`.

A pull request from any other branch is tested the same way, but its bottles
are published only by running **brew pr-pull** by hand with its number.
