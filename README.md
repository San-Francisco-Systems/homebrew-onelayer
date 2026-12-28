# OneLayer for Apple silicon Macs

Install the OneLayer command-line client and MCP server with [Homebrew](https://brew.sh/). You can download the client without a GitHub account. Access to your team's data requires a OneLayer account and the appropriate permissions.

```sh
brew install san-francisco-systems/onelayer/onelayer
onelayer --version
```

## Sign in

Get the server address from your team. In OneLayer, open **Settings → Connect OneLayer** and copy the login command. The first sign-in uses `onelayer login <server-url>`. Complete sign-in in your browser.

For subsequent sign-ins, run `onelayer login`. Use `onelayer logout` to sign out. Run `onelayer --help` for commands or `onelayer mcp --help` for MCP.

## Update

```sh
brew update
brew upgrade onelayer
```

## Remove

Run `onelayer logout` before uninstalling. Removing the program alone leaves your sign-in in the macOS keychain.

```sh
onelayer logout
brew uninstall onelayer
```

## About

OneLayer is proprietary software of San Francisco Systems and is not open source. This repository does not contain its source code. The [third-party notices](THIRD_PARTY_NOTICES.md) cover only the libraries they name.

[Version 0.1.1](https://github.com/San-Francisco-Systems/homebrew-onelayer/releases/tag/v0.1.1) was built from commit `e0bf004afb7bdbc0a0beb87517585453512ad351`. Homebrew verifies the binary against the SHA-256 in the formula.
