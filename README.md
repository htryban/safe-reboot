# Safe Reboot

A tiny Magisk / KernelSU / KernelSU-Next module that makes sure storage writes are flushed before you reboot.

## Why

On f2fs, files written just before a reboot can come back zero-filled if the kernel hadn't flushed them to disk yet. Freshly installed modules, `keybox.xml`, and other `/data/adb` files are the usual victims. Linux writes dirty data back after ~30 s (`dirty_expire_centisecs=3000`, checked every 5 s), so rebooting within that window after an install is risky. Root managers have no pre-shutdown hook, so a module can't intercept every reboot. This module covers it in two ways instead.

## What it does

- **Action button** (`action.sh`): runs `sync` twice, then performs a normal Android reboot via `/system/bin/svc power reboot`. Use it in place of the manager's Reboot button after installing or updating modules.
- **Background watcher** (`service.sh`): after boot, watches `/data/adb`, `/data/adb/modules`, `/data/adb/modules_update`, `/data/adb/tricky_store`, `/data/adb/service.d` and `/data/adb/post-fs-data.d` with `inotifyd` (event-driven, no polling). Any create, write, move or delete there triggers `sync` at +3 s, +15 s and +45 s. Bursts of changes are debounced into one cycle. Each cycle is logged to `/data/adb/modules/safe_reboot/sync.log`, which is cleared at each boot.

The watcher reacts to directory-level events, so a reboot fired within a second or two of an install can still beat it. The Action button is the guaranteed path.

## Install

Download the zip from [Releases](../../releases) and install it from your root manager, then reboot once to start the watcher.

## Build

```sh
./build.sh
```

## License

MIT
