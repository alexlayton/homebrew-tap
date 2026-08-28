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

The formula installs the prebuilt Harness release artifact for macOS on Apple Silicon or Intel and for Linux on Intel. This makes installation fast and does not require Rust.

## Maintain the formula

The Harness release must be published on GitHub before users can install it. For each new Harness release, update this tap with:

```sh
script/update-harness 0.2.0
ruby -c Formula/harness.rb
brew style Formula/harness.rb
git diff --check
```

`script/update-harness` downloads the release checksum file and updates the artifact URLs and checksums in the formula.
