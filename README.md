# Vachagan's Homebrew tap

Install Mac apps and command-line tools published by Vachagan Grigoryan.

## Install

Add the tap with Homebrew, then run the install command for the package you want.

```sh
brew tap vachagangrigoryan/tap
```

Installing with the full package name grants Homebrew trust for that package. [Homebrew Tap Trust](https://docs.brew.sh/Tap-Trust)

### Mac apps

| App | What it does | Requirements | Install |
| --- | --- | --- | --- |
| [Resources](Casks/resources-mac.rb) | System monitor inspired by GNOME Resources | macOS 13+, Apple Silicon or Intel | `brew install --cask vachagangrigoryan/tap/resources-mac` |
| [Disk Sweep](Casks/disk-sweep.rb) | Finds caches, build output, and Docker data you can clean up | macOS 13+, Apple Silicon or Intel | `brew install --cask vachagangrigoryan/tap/disk-sweep` |
| [Mnome](Casks/mnome.rb) | GNOME Shell-style top bar, overview, workspaces, tiling, and gestures | macOS 15+, Apple Silicon | `brew install --cask vachagangrigoryan/tap/mnome` |
| [Vogi](Casks/vogi.rb) | Chats, spaces, and voice and video calls | macOS 11+, Apple Silicon | `brew install --cask vachagangrigoryan/tap/vogi` |

The apps are distributed without notarization. If macOS blocks an app on first launch, go to **System Settings → Privacy & Security** and choose **Open Anyway**.

### Command-line tools

| Tool | What it does | Requirements | Install |
| --- | --- | --- | --- |
| [Terms](Formula/terms.rb) | Terminal toolkit for listing, search, JSON, selection, navigation, history, and Git | macOS or Linux, ARM64 or x86-64 | `brew install --formula vachagangrigoryan/tap/terms` |
| [Prime](Formula/prime.rb) | Worker and local dashboard for the Prime network | macOS | `brew install --formula vachagangrigoryan/tap/prime` |
| [Prime Worker Preview](Formula/prime-worker-preview.rb) | Separate volunteer worker preview for the Test Math prime archive | macOS | `brew install --formula vachagangrigoryan/tap/prime-worker-preview` |
| [Shert](Formula/shert.rb) | Rootless developer preview for building and running native OCI workloads on Apple Silicon | macOS 13+, Apple Silicon | `brew install --formula vachagangrigoryan/tap/shert` |

After installing Shert, enable the preview for your current shell and check the setup.

```sh
export SHERT_EXPERIMENTAL_DARWIN=1
shert doctor
```

See the [Shert macOS install and usage guide](https://github.com/VachaganGrigoryan/shert/blob/main/docs/INSTALL-MACOS.md) for a first workload example.

## Upgrade

Run `brew update` to refresh Homebrew and the tap. To upgrade an installed package, use its name and package type, as in these examples.

```sh
brew upgrade --cask vachagangrigoryan/tap/resources-mac
brew upgrade --formula vachagangrigoryan/tap/terms
```

## Why two folders?

Homebrew uses these directories to discover the tap's package definitions. [Homebrew tap layout](https://docs.brew.sh/How-to-Create-and-Maintain-a-Tap)

- [`Casks/`](Casks/) describes how to install ready-made Mac apps. This tap's casks unpack release downloads and place the `.app` bundles in Applications by default. The [Resources for Mac](https://resources.vachagan.dev) [release workflow](https://github.com/VachaganGrigoryan/resources-mac/blob/main/.github/workflows/release.yml) updates the Resources and Disk Sweep casks.
- [`Formula/`](Formula/) describes how to install command-line tools. The two Prime formulae build from source. Shert and Terms install prebuilt binaries.
