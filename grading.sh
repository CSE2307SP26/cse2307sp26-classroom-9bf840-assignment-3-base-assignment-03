#!/bin/bash

score=0
while read StudentKey
do
	git clone https://github.com/CSE2307SP26/$StudentKey.git
	cd $StudentKey
	git checkout cipher
	
	git checkout `git rev-list -1 --before="2026-02-12 10:00" cipher`

	javac Cipher.java
	java Cipher
	
	if [[ -f "output.txt" ]]; then
		if [[ $(cat output.txt) = $(cat ../expected_output.txt) ]]; then
			score=1
		else 
			score =0
		fi
	else
		score=0
	fi

	rm -rf $StudentKey
	cd ..

echo $StudentKey:$score
done
			
