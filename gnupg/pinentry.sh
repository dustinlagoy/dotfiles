#!/bin/sh
case "${PINENTRY_USER_DATA-}" in
*USE_TTY=1*)
  exec /usr/bin/pinentry-curses "$@"
  ;;
esac
if [ -z "${DISPLAY-}" ]; then
  exec /usr/bin/pinentry-curses "$@"
fi
exec /usr/bin/pinentry-gtk-2 "$@"
