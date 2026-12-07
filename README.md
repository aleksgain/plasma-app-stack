# App Stack

[![KDE Store](https://img.shields.io/badge/KDE%20Store-App%20Stack-1d99f3?logo=kde&logoColor=white)](https://store.kde.org/p/2383697/)

A macOS-style **Applications stack** for the KDE Plasma 6 panel or dock.
Click the icon and a grid of all your installed apps pops up, sorted A–Z;
click an app to launch it.

![App Stack open from a left-side dock, showing a grid of installed apps](screenshot.png)

- Uses Plasma's own app list, so it shows proper app names and themed icons
  and updates itself when apps are installed or removed
- Single-click launch by default (double-click optional)
- Configurable panel icon, app icon size (32–96 px), columns and visible rows

## Install

From the [KDE Store](https://store.kde.org/p/2383697/): right-click your panel → **Add Widgets…** → **Get New Widgets…** → **Download New Plasma Widgets…** → search for **App Stack**.

From source:

```sh
git clone https://github.com/aleksgain/plasma-app-stack.git
cd plasma-app-stack
kpackagetool6 -t Plasma/Applet -i package     # first install
kpackagetool6 -t Plasma/Applet -u package     # update an existing install
```

Then add **App Stack** to a panel like any other widget.

## Releasing

1. Bump `Version` in `package/metadata.json` and commit.
2. Tag and push: `git tag v1.2.0 && git push origin main v1.2.0`
3. The [Release workflow](.github/workflows/release.yml) builds the `.plasmoid`
   and publishes it on the [Releases page](https://github.com/aleksgain/plasma-app-stack/releases).
   It fails if the tag doesn't match the version in `metadata.json`.
4. Upload that file on the [KDE Store page](https://store.kde.org/p/2383697/)
   (the store has no upload API, so this step is manual).

To build locally instead: `./build.sh` writes `dist/app-stack-<version>.plasmoid`.

## Requirements

Plasma 6.0 or newer.

App Stack relies on `org.kde.plasma.private.kicker`, the same internal module
Plasma's built-in launchers use. It isn't a stable public API, so a future Plasma
release could require an update — please open an issue if it breaks.

## License

GPL-2.0-or-later. See [LICENSE](LICENSE).
