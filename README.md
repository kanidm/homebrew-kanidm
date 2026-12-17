# homebrew-kanidm

Kanidm Casks for installation - please see https://github.com/kanidm/kanidm for the project.

## Installation: 

Tap the repository:

```
brew tap kanidm/kanidm
```

Install the package of your choice:

```
brew install kanidm
```

## Automated release updates

Pull requests build and test the checked-out formula from source on Ubuntu and
Apple Silicon macOS. On Linux, the formula uses Homebrew's `systemd` package
for libudev. The **Install Kanidm (Homebrew)** check requires both builds.
The **Homebrew spec update checker** also runs on pull requests, without
release credentials or any writes to GitHub.

The scheduled updater runs with the checked-in uv lockfile and opens or updates
one release PR. It automatically requests squash auto-merge once the release PR
has the required checks configured. Repository setup:

1. Enable squash merging and auto-merge in the repository settings.
2. Require **Install Kanidm (Homebrew)** and **dependency-review** on the
   default branch, with checks from GitHub Actions. Require branches to be
   up to date and ensure the release App cannot bypass the rules.
3. Add `RELEASE_APP_CLIENT_ID` and `RELEASE_APP_PRIVATE_KEY` as repository
   Actions secrets. Install the App only on this repository, with Contents
   and Pull requests write access.

The updater waits for GitHub to report both checks as required on the release
PR before asking for squash auto-merge. If enabling auto-merge fails, the
next run retries the same open PR even when its formula is unchanged.
