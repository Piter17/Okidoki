---
description: Keep the Flutter app's barrel files synchronized with Barreler
applyTo: 'app/**'
---

# Barreler

- `app/barreler.yaml` is the source of truth for the barrel files that export
  whole directories in the `app` project.
- Never edit Barreler output manually. When a file is added, moved, deleted, or
  renamed under a configured directory, let Barreler update the corresponding
  barrel file.
- Import through an existing barrel when that matches the surrounding code.
  Change `barreler.yaml` only when the set of exported directories or the
  generated exports must intentionally change.

## Watch mode

During autonomous development in `app`, make sure the `barreler watch` process
for `app` is already running:

1. Check running processes before starting anything. Do not start a duplicate.
2. If no watcher is running for `app`, run the existing VS Code task
   `Run barreler (WATCH)` or run `barreler watch` with `app` as the working
   directory. Keep that process and its stdin available for the rest of the
   change.
3. After filesystem changes, allow the watcher to regenerate the barrel files.
   If the expected output was not generated, send the single character `r` to
   the running watcher's stdin to request a refresh. Send it to the existing
   process; do not start another watcher.
4. Verify that the generated barrel files contain the expected exports and
   include their changes in the final diff. Never replace a missing generated
   update with a manual edit.
