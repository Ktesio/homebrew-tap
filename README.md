# Ktesio Homebrew Tap

Homebrew tap for the Ktesio org's command-line tools.

Two formulae live here:

- `hekma` — run AI agents like services: supervise their lifecycle, meter real token usage, and enforce dollar budgets ([Ktesio/hekma](https://github.com/Ktesio/hekma))
- `ktb` — Ktesio Build: memory, context, model routing and verification for AI coding agents ([Ktesio/build](https://github.com/Ktesio/build))

## Install hekma

After a `hekma` release publishes its formula:

```bash
brew install ktesio/tap/hekma
```

## Install ktb

After a `ktb` release publishes its formula:

```bash
brew install ktesio/tap/ktb
```

Or tap the repository first:

```bash
brew tap ktesio/tap
brew install hekma
brew install ktb
```

Formulae live under `Formula/` and are updated by each project's release workflow.
