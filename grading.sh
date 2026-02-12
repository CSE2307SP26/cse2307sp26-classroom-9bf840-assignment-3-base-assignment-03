#!/bin/bash

EXP_OUTPUT=(cat $1)
SCORE=0

while read LINE
do
	git clone https://github.com/CSE2307SP26/$LINE.git
	cd $LINE
	git checkout cipher
	git checkout 'cipher@{2026-02-12 10:00:00}'
	javac Cipher.java
	java Cipher
	if [[ -f $2 ]]
	then	
		if [[ $(cat $2)==$EXP_OUTPUT ]]
		then
			SCORE=1
		else
			SCORE=0
		fi
	else
		SCORE=0
	fi
	echo "$LINE: $SCORE"
	cd ..
done 
