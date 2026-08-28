# Homebrew tap for Harness

This repository contains the Homebrew formula for [Harness](https://github.com/alexlayton/harness).

## Install

Install the tap and Harness:

```sh
brew tap alexlayton/tap
brew install harness
```

Or use one command:

```sh
brew install alexlayton/tap/harness
```

Upgrade to the newest formula version:

```sh
brew update
brew upgrade harness
```

The formula builds Harness from source on macOS and Linux with the `fast-release` Cargo profile. This avoids the macOS Gatekeeper problem that can occur with a downloaded binary that is not notarized. Homebrew installs Rust as a build-only dependency.

## Maintain the formula

The Harness release must be published on GitHub before users can install it. For each new Harness release, update this tap with:

```sh
script/update-harness 0.2.0
ruby -c Formula/harness.rb
brew style Formula/harness.rb
git diff --check
```

`script/update-harness` downloads the GitHub source archive and updates the version URL and checksum in the formula.
