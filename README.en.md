# rapture — Flutter proxy-client UI prototype

[简体中文](README.md)

A Flutter proxy-management interface and design prototype inspired by v2rayN, with servers, groups, connection status, statistics, logs, and settings screens.

> **Important: this version simulates connection status and traffic statistics. It does not include a real V2Ray/Xray core or establish an actual proxy tunnel.**

## 3-minute UI walkthrough (no actual proxy connection)

Start the Linux local development version using the instructions below:

1. Open Servers and add a synthetic entry: name Demo, address demo.invalid (reserved test domain), port 10000, and one available protocol option. Do not enter real credentials.
2. Create a Demo group; practice assigning, searching and editing the entry.
3. Connect; after a short delay, the UI should show **simulated** time and upload/download statistics. Disconnect should return to the disconnected state.

**These values are simulated and do not establish a real network connection.** Losing test entries after quitting is consistent with the current in-memory state, not an old-data migration failure. Actual proxy functionality, security settings and persistent storage still require separate implementation and verification.

## Features and status

| Feature | Current status |
| --- | --- |
| Servers | Add, edit, remove, duplicate, search, and group entries; models include VMess, VLESS, Shadowsocks, and Trojan options |
| Groups | Default group, creation, editing, deletion, assignment |
| Connection | Simulated connection/disconnection, elapsed time, speeds, cumulative data |
| Logs and settings | Display, filtering, and settings UI; not evidence of actual network logs or integrated OS functionality |
| Persistence | Server/group state currently lives in Provider memory; complete across-restart persistence is not implemented |
| Platforms | The repository contains only the Linux runner; other native platform projects and support remain unverified |

## Local UI development

- Flutter SDK and Dart 3.x as specified in [pubspec.yaml](pubspec.yaml) (>= 3.0.0, < 4.0.0).
- Flutter's Linux desktop toolchain is required on Linux.

```sh
flutter pub get
flutter run -d linux
```

Use `flutter build linux` for a local desktop UI build. The present interface is predominantly Chinese. Other languages, system proxy integration, and cross-platform support require additional development. No build was executed during the documentation review.

## Layout

- [lib/main.dart](lib/main.dart): application entry point and Material 3 interface.
- [lib/models](lib/models): server, group, and connection models.
- [lib/providers](lib/providers): server/group, simulated connection, and settings state.
- [lib/screens](lib/screens): home, servers, groups, logs, and settings.
- [lib/widgets](lib/widgets): server rows, editing dialog, group components.
- [linux](linux): the runner included in this repository.

Manifest dependencies include provider, path_provider, uuid, and intl.

## Planned and unverified

Real proxy-core integration, persistence, configuration import/export, subscriptions, tray, automatic updates, routing/PAC, and traffic limits remain planned or unverified. Do not rely on simulated connection status or statistics for network/security/privacy decisions.

Related original documents: [Getting Started](GETTING_STARTED.md) · [Demo Guide](DEMO_GUIDE.md) · [Project Summary](PROJECT_SUMMARY.md) · [Material 3 update](MATERIAL3_UPDATE.md). Reconcile historical status claims with current source.

## License and feedback

The original README states MIT License; no standalone LICENSE file is present. Issues and pull requests are welcome.
