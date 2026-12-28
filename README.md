# homebrew-tap

Official Homebrew tap for `futuretea` CLI tools, distributing prebuilt native binaries for macOS (`arm64`, `x64`) and Linux (`arm64`, `x64`) verified against each release's `SHA256SUMS.txt`.

## Installation

```bash
# Install directly without tapping first
brew install futuretea/tap/tea-mcp
brew install futuretea/tap/tea-mcp-cred-obot
brew install futuretea/tap/tea-memory
brew install futuretea/tap/tea-guard
brew install futuretea/tap/tea-workflow
brew install futuretea/tap/tea-lens
```

Or tap once and install by formula name:

```bash
brew tap futuretea/tap
brew install tea-mcp tea-mcp-cred-obot tea-memory tea-guard tea-workflow tea-lens
```

## Formulas

| Formula | Description | Repository |
|---------|-------------|------------|
| `tea-mcp` | Cross-platform Rust CLI client for the Model Context Protocol (MCP) | [futuretea/tea-mcp](https://github.com/futuretea/tea-mcp) |
| `tea-mcp-cred-obot` | Standalone Obot device-code credential provider plugin for tea-mcp | [futuretea/tea-mcp](https://github.com/futuretea/tea-mcp) |
| `tea-memory` | Local semantic memory service and CLI for AI coding agents | [futuretea/tea-memory](https://github.com/futuretea/tea-memory) |
| `tea-guard` | Cross-language repository entropy control and architecture gate CLI | [futuretea/tea-guard](https://github.com/futuretea/tea-guard) |
| `tea-workflow` | Declarative passive control-plane CLI for engineering delivery workflows | [futuretea/tea-workflow](https://github.com/futuretea/tea-workflow) |
| `tea-lens` | Symbol-first code intelligence CLI and LSP daemon for AI coding agents | [futuretea/tea-lens](https://github.com/futuretea/tea-lens) |

## Maintenance

Formulas are generated from [`catalog.json`](catalog.json) via [`scripts/sync-formulas.mjs`](scripts/sync-formulas.mjs) and synced automatically by [`.github/workflows/sync-formulas.yml`](.github/workflows/sync-formulas.yml) on:

- `repository_dispatch` (`release-published`) from upstream release workflows
- Manual `workflow_dispatch`
- Scheduled checks every 6 hours (fallback when no cross-repo dispatch token is configured)

To sync locally:

```bash
node scripts/sync-formulas.mjs
```
