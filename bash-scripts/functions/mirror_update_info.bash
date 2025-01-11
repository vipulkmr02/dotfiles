#!/bin/bash

function mirrors_update_info() {
	dir='/etc/pacman.d/'
	file='mirrorlist' 
	last_modified=$(stat $dir$file | grep Modify | cut -d ' ' -f 2-)
	now_sec=$(date +%s)
	then_sec=$(date -d "$last_modified" +%s)
	seconds_went=$(( now_sec - then_sec ))

	if [[ $seconds_went -lt 60 ]]; then
		printf "Mirrors updated \033[1mnow\033[0m"
		return
	fi

	if [[ $seconds_went -lt 3600 ]]; then
		echo "Mirrors updated \033[1m$(( seconds_went / 60 )) minute(s) ago\033[0m"
		return
	fi

	if [[ $seconds_went -lt 86400 ]]; then
        echo "Mirrors updated \033[1m$(( seconds_went / 3600 )) hour(s) & $(( seconds_went % 3600 )) minutes ago\033[0m"
		return
    else
        echo "Mirrors updated \033[1m$(( seconds_went / 86400 )) day(s) & $(( seconds_went % 86400 )) hour(s) ago\033[0m"
		return
	fi

}

