#!/bin/sh

if [[ $1 == "set" ]]; then
	canberra-gtk-play -i audio-volume-change -d 'changeVolume'
	brightnessctl s "${2}%"
fi

brightness=$(brightnessctl i | grep Current | cut -f4 -d' ' | sed -e "s/(//g" -e "s/%)//g")

echo $brightness > /tmp/current_brightness
echo $brightness
