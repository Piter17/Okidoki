It is repository for communicator app. Tested on Web, Android and Mac. Repository for server is [here](https://github.com/Piter17/okidoki.backend). At the moment email is not verified so you can use any email in registration. However you cannot restore your password if forgotten.

Chat drafts and scroll positions are retained separately for each channel while
the app session is open. They are kept in memory and are not restored after
logging out or restarting the app.

## api_bindings
In api_bindings directory execute ./api_gen.sh. This will generate library with api mappings based on openapi schema. Requires installation of [openapi-generator-cli](https://github.com/OpenAPITools/openapi-generator-cli). Make sure if address in ./api_gen.sh is correct for your envinroment.

# Cheatsheet with useful comands

## app
```sh
dart run build_runner watch --force-jit
bareller watch
fluttergen
```

## riverpod_devtools
```sh
dart run riverpod_devtools:analyze
dart run riverpod_devtools:analyze --watch
```

## misc
```sh
scrcpy -e --mouse-bind=++++ --no-audio
```

## Visual widget catalog

The shared scenarios live in
`lib/visual_catalog/visual_catalog.dart`. Flutter Widget Preview and golden
tests render the same fixture data and Okidoki theme wrapper.

Start the local web catalog from `app`:

```sh
flutter widget-preview start
```

To add a widget to the catalog, add a deterministic scenario to
`visualScenarios`, then add the corresponding public preview function in
`lib/visual_catalog/previews.dart`. Provider-backed screens must use explicit
fixtures or overrides in `VisualScenarioWidget`; do not call production APIs,
storage, SignalR, or native file pickers from a visual scenario.

The first Widget Preview card is the shared **Theme configuration** panel. It
controls two independent slots, Theme 1 and Theme 2. Each component preview then
renders the same scenario side by side with those slots, so every change is
visible across the complete catalog.

Both slots can select brightness, use a predefined primary color, accept a
custom `#RRGGBB` primary color, or override/reset the background color without
changing stored app settings. These catalog controls are not included in
golden tests.

Run the visual regression tests:

```sh
flutter test --tags golden
```

After an intentional visual change, regenerate and review the PNG files before
committing them:

```sh
flutter test --update-goldens --tags golden
```

Only `app/test/visual/goldens/ci/` is tracked. It is the Linux-stable Alchemist
baseline used by CI and is intentionally rendered with the Ahem font. Local
platform goldens are ignored and provide human-readable diagnostics. The CI
workflow disables updates and fails when pixels differ. Download the
`golden-failures` artifact from a failed run to review expected, actual, and
diff images.

GitHub's PR file diff shows committed CI baseline changes as image diffs. Keep
scenarios focused and names stable so that unrelated pixels do not obscure the
intended change.
