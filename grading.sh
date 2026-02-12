#!/bin/bash

EXPECTEDOUTPUT=$1
OUTPUT=$2

while read LINE
do
	git clone https://github.com/CSE2307SP26/$LINE.git
	cd $LINE
	git checkout cipher
	#git checkout 'cipher@{2026-02-12 10:00:00}' NOT WORKING????????????
	javac Cipher.java
	java Cipher
	if [[ -f $OUTPUT ]]
	then
		if [[ $(cat ../$1) == $(cat $2) ]]
		then
			echo $LINE : 1
		else
			echo $LINE : 0
		fi
	else
		echo $LINE : 0
	fi
	cd ..
	rm -rf $LINE
done

