#!/bin/bash

exOutput=$(cat expected_output.txt)
stuOutput="output.txt"

while read -r line
do
	WUSTL_KEY=$line
	git clone https://github.com/CSE2307SP26/$WUSTL_KEY.git
	cd $WUSTL_KEY
	git checkout -b cipher
	git log --until "2026-02-12T10:00:00"
	javac Cipher.java
	java Cipher.java
	if [-f, stuOutput]
        then
                if [[ $stuOutput==$exOutput ]]
                then
                        score=1
                else
                        score=0
                fi
        else
		score=0
        fi
	echo $score
        cd -
done
