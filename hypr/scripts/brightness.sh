#!/usr/bin/env bash

notification_timeout=250
step=1

get_backlight() {
  brightnessctl -m | cut -d, -f4 | sed 's/%//'
}

notify_user() {
  current=$new_brightness
  notify-send -e -h string:x-canonical-private-synchronous:osd -u low -i "/home/nerdrunner/Pictures/Icons/brightness.svg" "Brightness: " "$current%"
}

change_backlight() {
  local current_brightness new_brightness
  current_brightness=$(get_backlight)

  if [[ "$1" == "+${step}%" ]]; then
    new_brightness=$((current_brightness + step))
  elif [[ "$1" == "-${step}%" ]]; then
    new_brightness=$((current_brightness - step))
  fi

  brightnessctl set "${new_brightness}%"
  notify_user
}

case "$1" in
"--get")
  get_backlight
  ;;
"--inc")
  change_backlight "+${step}%"
  ;;
"--dec")
  change_backlight "-${step}%"
  ;;
*)
  get_backlight
  ;;
esac
