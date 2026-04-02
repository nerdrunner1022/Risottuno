#!/usr/bin/bash

# notification_timeout=250
step=1
muted_icon="/home/nerdrunner/Pictures/Icons/mute.svg"
unmuted_icon="/home/nerdrunner/Pictures/Icons/sound.svg"

get_volume() {
    wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{printf "%.0f\n", $2 * 100}'
}

get_mute_status() {
    wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -q "\[MUTED\]"
    echo $?
}

notify_volume() {
    local current=$1
    notify-send -e -h string:x-canonical-private-synchronous:osd -u low -i "$unmuted_icon" "Volume: " "$current%"
}

notify_mute() {
    if [ $(get_mute_status) -eq 0 ]; then
        notify-send -e -h string:x-canonical-private-synchronous:osd -u low -i "$muted_icon" "Volume: " "Muted"
    else
        notify-send -e -h string:x-canonical-private-synchronous:osd -u low -i "$unmuted_icon" "Volume: " "Unmuted"
    fi
}

change_volume() {
    local current_volume new_volume
    current_volume=$(get_volume)

    if [[ "$1" == "+${step}%" ]]; then
        new_volume=$((current_volume + step))
    elif [[ "$1" == "-${step}%" ]]; then
        new_volume=$((current_volume - step))
    fi

    wpctl set-volume @DEFAULT_AUDIO_SINK@ "${new_volume}%"
    # wpctl set-mute @DEFAULT_AUDIO_SINK@ 0  # Unmute when changing volume
    notify_volume "$new_volume"
}

toggle_mute() {
    if [ $(get_mute_status) -eq 0 ]; then
        wpctl set-mute @DEFAULT_AUDIO_SINK@ 0  # unmute
    else
        wpctl set-mute @DEFAULT_AUDIO_SINK@ 1  # mute
    fi
    notify_mute
}

case "$1" in
    "--get")
        get_volume
        ;;
    "--inc")
        change_volume "+${step}%"
        ;;
    "--dec")
        change_volume "-${step}%"
        ;;
    "--toggle-mute")
        toggle_mute
        ;;
    *)
        get_volume
        ;;
esac
