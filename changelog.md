# Changelog

## v1.2

### What's new
- **New icon.** Shown on the module's action shortcut and in the README.
- **Update checks.** Your root manager can now tell you when a new version is out, and show its changelog.

No changes to how the module works.

### Upgrading
Install this zip from your root manager and reboot.

## v1.1

First release.

- **Action button**: flushes pending writes to storage (`sync`), then does a normal Android reboot via `/system/bin/svc power reboot`. Use it instead of the manager's Reboot button after installing modules.
- **Background watcher**: `inotifyd` watches `/data/adb`, `modules`, `modules_update`, `tricky_store` and `service.d`, and syncs 3, 15 and 45 seconds after any change.
