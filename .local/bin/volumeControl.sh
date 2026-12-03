#!/bin/bash

# You can call this script like this:
# $ ./volumeControl.sh up {}
# $ ./volumeControl.sh down {}
# $ ./volumeControl.sh mute

# Script modified from these wonderful people:
# https://github.com/dastorm/volume-notification-dunst/blob/master/volume.sh
# https://gist.github.com/sebastiencs/5d7227f388d93374cebdf72e783fbd6a


function get_volume {
  wpctl get-volume @DEFAULT_AUDIO_SINK@ | cut -c 9-12 | awk '{ print ($1 * 100) }'
}

function is_mute {
  wpctl get-volume @DEFAULT_AUDIO_SINK@ | cut -c 14- | grep [MUTED] > /dev/null
}

function get_icon {
  if [ $volume -le 0 ] ; then
    icon=/home/$USER/.local/share/icons/Nordzy/status/scalable/notification-audio-volume-off.svg
  elif [ $volume -gt 0 ] && [ $volume -le 33 ] ; then
    icon=/home/$USER/.local/share/icons/Nordzy/status/scalable/notification-audio-volume-low.svg
  elif [ $volume -gt 33 ] && [ $volume -lt 66 ] ; then
    icon=/home/$USER/.local/share/icons/Nordzy/status/scalable/notification-audio-volume-medium.svg
  elif [ $volume -ge 66 ] ; then
    icon=/home/$USER/.local/share/icons/Nordzy/status/scalable/notification-audio-volume-high.svg
  fi
}

function send_notification {
  if is_mute ; then
    icon=/home/$USER/.local/share/icons/Nordzy/status/scalable/notification-audio-volume-muted.svg
    dunstify -u low -i $icon -h string:x-dunst-stack-tag:volume -h int:value:0 "Mute"
  else
    volume=$(get_volume)
    get_icon
    dunstify -u low -i $icon -h string:x-dunst-stack-tag:volume -h int:value:$volume "$volume"
  fi
}

case $1 in
  up)
    wpctl set-mute @DEFAULT_AUDIO_SINK@ 0
    wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 0.05+
    send_notification
    ;;
  down)
    wpctl set-mute @DEFAULT_AUDIO_SINK@ 0
    wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 0.05-
    send_notification
    ;;
  mute)
    wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
    send_notification
    ;;
esac