#!/bin/bash

# You can call this script like this:
# $ ./brightnessControl.sh up {}
# $ ./brightnessControl.sh down {}

# Script inspired by these wonderful people:
# https://github.com/dastorm/volume-notification-dunst/blob/master/volume.sh
# https://gist.github.com/sebastiencs/5d7227f388d93374cebdf72e783fbd6a

function get_brightness {
  b_current=$(brightnessctl g)
  b_max=$(brightnessctl m)
  echo $((b_current*100/b_max))
}

function get_icon {
  if [ $brightness -le 0 ] ; then
    icon=/home/$USER/.local/share/icons/Nordzy/status/scalable/notification-display-brightness-off.svg
  elif [ $brightness -gt 0 ] && [ $brightness -le 33 ] ; then
    icon=/home/$USER/.local/share/icons/Nordzy/status/scalable/notification-display-brightness-low.svg
  elif [ $brightness -gt 33 ] && [ $brightness -lt 66 ] ; then
    icon=/home/$USER/.local/share/icons/Nordzy/status/scalable/notification-display-brightness-medium.svg
  elif [ $brightness -ge 66 ] && [ $brightness -lt 100 ] ; then
    icon=/home/$USER/.local/share/icons/Nordzy/status/scalable/notification-display-brightness-high.svg
  elif [ $brightness -ge 100 ] ; then
    icon=/home/$USER/.local/share/icons/Nordzy/status/scalable/notification-display-brightness-full.svg
  fi
}

function send_notification {
  brightness=$(get_brightness)
  get_icon
  dunstify -u low -i $icon -h string:x-dunst-stack-tag:brightness -h int:value:$brightness "$brightness"
}

case $1 in
  up)
    brightnessctl -n2 set $2%+
    send_notification
    ;;
  down)
    brightnessctl -n2 set $2%-
    send_notification
    ;;
esac
