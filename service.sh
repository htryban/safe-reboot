#!/system/bin/sh
# Sync storage shortly after anything changes in the module / root-config dirs,
# so a reboot right after installing a module doesn't lose unflushed data.
MODDIR=${0%/*}
PEND=/dev/safe_reboot_pending
LOG=$MODDIR/sync.log

until [ "$(getprop sys.boot_completed)" = "1" ]; do sleep 5; done
: > "$LOG"

trigger() {
  [ -f "$PEND" ] && return
  touch "$PEND"
  (
    sleep 3;  sync
    sleep 12; sync
    sleep 30; sync
    echo "$(date '+%m-%d %H:%M:%S') synced after: $1" >> "$LOG"
    rm -f "$PEND"
  ) &
}

while true; do
  set --
  for d in /data/adb /data/adb/modules /data/adb/modules_update /data/adb/tricky_store /data/adb/service.d /data/adb/post-fs-data.d; do
    [ -d "$d" ] && set -- "$@" "$d:wnymdx"
  done
  inotifyd - "$@" | while read -r ev dir name; do
    trigger "$dir/$name"
  done
  # inotifyd exits if a watched dir disappears (e.g. modules_update cleaned up); re-arm
  sleep 5
  [ -f "$LOG" ] && tail -n 50 "$LOG" > "$LOG.tmp" && mv "$LOG.tmp" "$LOG"
done
