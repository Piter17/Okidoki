# Okidoki

Okidoki is a cross-platform chat application built with Flutter and Dart. It
provides channel-based conversations, real-time events, typing indicators, and
profile and community interactions through a REST API and SignalR.

The app has been tested on the web, Android, and macOS. The backend is developed
in a separate repository:
[Piter17/okidoki.backend](https://github.com/Piter17/okidoki.backend).

> **Status:** Okidoki is under active development. The current development
> server does not require email verification, so any email can be used during
> registration. Password recovery is not available yet.

## Features

- User authentication and local session storage
- Friends, communities, channels, and chat messages
- Real-time message updates, presence events, and typing indicators
- Channel-specific draft and scroll-position retention during an app session
- Invitation links
- English and Polish localization
- Light, dark, and system-controlled application appearance
- Responsive Flutter UI for mobile and desktop-style layouts
- A shared visual widget catalog and golden-test scenarios

## Technology stack

### Application

| Area | Technologies |
| --- | --- |
| UI and application framework | Flutter, Dart, Material |
| State and dependency injection | Riverpod, Hooks Riverpod |
| Navigation | AutoRoute |
| HTTP and API models | Dio, OpenAPI-generated bindings, JSON Serializable |
| Real-time communication | ASP.NET Core SignalR |
| Local data and secrets | SQLite, Sqflite, Shared Preferences, Flutter Secure Storage |
| Forms | Reactive Forms |
| UI support | Flutter SVG, Flutter Markdown, Skeletonizer, Cue, desktop context menu |
| Code generation | Riverpod Generator, Freezed, AutoRoute Generator, build_runner |
| Quality and tooling | Flutter tests, Alchemist golden tests, Flutter Widget Preview, Riverpod DevTools |
| Localization | Flutter localization and ARB files |

## Repository layout

```text
.
├── app/   # Flutter application
└── libs/  # Workspace packages used by the application
```

The repository is a Dart/Flutter workspace. The app depends on the packages in
`libs` through local path dependencies, so they are developed and versioned
together with the application.

## Local libraries

### `api_bindings`

A generated Dart Dio client for the backend OpenAPI schema. It provides the API
models and endpoint bindings used by the application and shares
`snowflake_id` for identifier mapping.

### `flutter_titlebar`

A Flutter desktop plugin for managing a custom native title bar on Linux,
macOS, and Windows.

### `json_convert_gen`

A build-time generator that creates a registry for JSON-serializable models.
It supports the application's generic conversion path.

### `signalr_client`

The workspace uses the existing
[`signalr_netcore`](https://pub.dev/packages/signalr_netcore) SignalR client.
This local copy has been extended with strongly typed hub callback methods
such as `onTyped`, `onTyped2`, and higher-arity variants, together with
typed deserialization. The extension gives hub event handlers compile-time
parameter types while retaining the upstream client's transport and connection
behavior.

The application uses this typed API to handle events such as new or edited
messages, channel updates, presence changes, invitations, and typing
notifications.

### `snowflake_id`

A shared implementation for Snowflake-based IDs. It is used in application
domain code and in OpenAPI-generated models.

## Requirements

- Dart `3.13` or newer
- Flutter `3.47` or newer
- Platform-specific Flutter tooling for the target you want to run:
  Android, web, or macOS
- The Okidoki backend, or another compatible backend exposing the same API and
  SignalR contract

## Getting started

From the repository root:

```sh
cd app
flutter pub get
dart run build_runner build --force-jit
flutter run
```

For Flutter web development, select a browser supported by your local Flutter
installation:

```sh
flutter run -d chrome
```

## Backend configuration

The application uses compile-time environment values from
`app/lib/core/release_config.dart`:

| Value | Purpose | Development default |
| --- | --- | --- |
| `API_URL` | Backend base URL | `https://api-dev.okidoki.fun/` |
| `APP_URL` | Web application base URL used for links and invitations | `https://test.okidoki.fun/` |

Override them when running or building the app:

```sh
flutter run \
  --dart-define=API_URL=http://localhost:5000/ \
  --dart-define=APP_URL=http://localhost:6226/
```

The SignalR endpoint is derived as `${API_URL}hubs/realtime`.

## Development

Run code generation while iterating on Riverpod, routing, Freezed, JSON, and
other generated sources:

```sh
cd app
dart run build_runner watch --force-jit
```

The repository uses Barreler for configured barrel files. If files are added,
moved, or removed under `app/lib`, run its watcher from `app`:

```sh
barreler watch
```

Run the test suite:

```sh
cd app
flutter test
```

Run the visual regression suite:

```sh
cd app
flutter test --tags golden
```

After an intentional visual change, regenerate and review the local golden
files with:

```sh
flutter test --update-goldens --tags golden
```

Only the Linux-stable CI baseline under `app/test/visual/goldens/ci/` is
tracked. The CI workflow fails when committed UI scenarios differ from that
baseline.

### Widget catalog

Start Flutter Widget Preview from `app`:

```sh
flutter widget-preview start
```

The shared scenarios live in
`app/lib/visual_catalog/visual_catalog.dart` and are reused by Widget Preview
and golden tests.

### API client generation

`libs/api_bindings` is generated from the backend OpenAPI document. To
regenerate it, install
[OpenAPI Generator CLI](https://github.com/OpenAPITools/openapi-generator-cli),
verify the schema URL in `libs/api_bindings/api_gen.sh`, and run:

```sh
cd libs/api_bindings
./api_gen.sh
```

## Main application capabilities

The client is organized into domain, provider, mutation, core, and presentation
layers. Its runtime initialization configures Riverpod, localization, routing,
secure and local storage, SignalR, logging, development database inspection,
and desktop title-bar integration.

For detailed maintainer notes and platform-specific development commands, see
[`app/README.md`](app/README.md).

## Related repositories

- Backend: [Piter17/okidoki.backend](https://github.com/Piter17/okidoki.backend)
