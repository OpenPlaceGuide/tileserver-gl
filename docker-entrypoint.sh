#!/bin/bash
if ! which -- "${1}"; then
  # first arg is not an executable
  if [ -e /tmp/.X99-lock ]; then rm /tmp/.X99-lock -f; fi
  export DISPLAY=:99
  # Filter out harmless xkbcomp keysym warnings (high keycodes for Wayland not supported in X11)
  Xvfb "${DISPLAY}" -nolisten unix 2> >(grep -vE "(Could not resolve keysym|XKEYBOARD keymap compiler|xkbcomp are not fatal)" >&2) &
  # Prefer system libraries over bundled native-addon libraries (e.g. canvas
  # ships an older libpng that conflicts with maplibre-gl-native's system libpng).
  export LD_LIBRARY_PATH="/lib/x86_64-linux-gnu${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
  exec node /usr/src/app/ "$@"
fi

exec "$@"
