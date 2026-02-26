#!/bin/bash

while read KEY
do
	git clone https://github.com/CSE2307SP26/$KEY.git
	cd $KEY
	git checkout cipher
	git checkout `git rev-list -n 1 --before="2026-02-12 10:00:00" cipher`
	if [[ -d "Cipher.java" ]]
	then
		javac Cipher.java
		java Cipher
		if [[ -d "$2" ]]
		then 
			if cmp -s "$2" "../$1" 
			then
				echo "$KEY 1"
			else 
				echo "$KEY 0"
			fi
		else
			echo "$KEY 0"
		fi
	else
		echo "$KEY 0"
	fi
done
