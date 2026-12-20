#!/usr/bin/env bash
# Restart the `cpit-hud` companion for Nuclear Option without touching the game or the CPit daemon.
# `cpit launch` spawns cpit-hud once; nothing respawns it, so use this after editing
# nuclear-option.yaml or deploying a new binary.
#
#   restart-hud.sh            # restart with the installed binary
#   restart-hud.sh --install  # install ~/Git/cpit-hud release build to ~/bin first
set -euo pipefail

config="${CPIT_HUD_CONFIG:-$HOME/.config/cpit-hud/nuclear-option.yaml}"
socket="${CPIT_SOCKET:-${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/cpit.sock}"
bin="$HOME/bin/cpit-hud"
log="${XDG_RUNTIME_DIR:-/tmp}/cpit-hud.log"

if [[ "${1:-}" == "--install" ]]; then
  (cd "$HOME/Git/cpit-hud" && cargo build --release)
  install -m 755 "$HOME/Git/cpit-hud/target/release/cpit-hud" "$bin"
fi

# SIGTERM makes cpit-hud zero its axis offsets before exiting.
if pgrep -x cpit-hud >/dev/null; then
  pkill -TERM -x cpit-hud
  for _ in {1..20}; do
    pgrep -x cpit-hud >/dev/null || break
    sleep 0.1
  done
fi

CPIT_SOCKET="$socket" setsid nohup "$bin" run --config "$config" >"$log" 2>&1 &
sleep 1.5
pgrep -a -x cpit-hud || { echo "cpit-hud failed to start; see $log" >&2; tail -5 "$log" >&2; exit 1; }
tail -3 "$log"
