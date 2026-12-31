# loaful/homebrew-tap

Homebrew formulae for [loaful](https://github.com/loaful) tools.

## Install `device-slot`

```bash
brew install loaful/tap/device-slot
```

Upgrade:

```bash
brew upgrade loaful/tap/device-slot
```

## Install `corex`

```bash
brew install loaful/tap/corex
corex install setup
```

`corex install setup` installs the skill and hooks for every agent it finds.

`Formula/corex.rb` is updated automatically by `.github/workflows/update-corex.yml`, which checks hourly for a new stable `loaful/corex` release. It accepts only `vX.Y.Z` tags and fails on any other, such as `v1.8.0-rc.1`.

Upgrade:

```bash
brew upgrade loaful/tap/corex
```

## Install `agentrig`

```bash
brew install loaful/tap/agentrig
rig init
rig skill install
```

Installs the `rig` binary. `rig init` bootstraps `~/.agents/resources`, and `rig skill install` installs the embedded operator skill.

`Formula/agentrig.rb` is updated automatically by `.github/workflows/update-agentrig.yml`, which checks hourly for a new stable `loaful/agentrig` release. It accepts only `vX.Y.Z` tags and fails on any other, such as `v1.0.0-rc.1`.

Upgrade:

```bash
brew upgrade loaful/tap/agentrig
```
