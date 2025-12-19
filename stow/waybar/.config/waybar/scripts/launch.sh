#!/bin/bash
hyprctl reload
killall -9 waybar &
killall -9 swaync &
sleep 0.2
waybar &
swaync &
