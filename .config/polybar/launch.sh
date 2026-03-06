#!/bin/bash

# Убить старые процессы polybar
killall -q polybar

# Подождать пока процессы завершатся
while pgrep -u $UID -x polybar >/dev/null; do sleep 1; done

# Запустить polybar на всех мониторах
if type "xrandr"; then
  for m in $(xrandr --query | grep " connected" | cut -d" " -f1); do
    MONITOR=$m polybar --reload main &
  done
else
  polybar --reload main &
fi
