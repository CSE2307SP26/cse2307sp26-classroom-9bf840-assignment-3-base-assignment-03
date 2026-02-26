#!/bin/bash

OutputFile="output.txt"
ExpectedOutput=$1

while read -r LINE
do
	git clone -q https://github.com/CSE2307SP26/$LINE.git
	cd ./$LINE/
	
	git checkout -q cipher
	LastValidCommit=$(git log -1 --until="2026-02-12 10:00:00" --pretty=format:"%H")
	git checkout -q $LastValidCommit 1> /dev/null
	
	javac Cipher.java
	java Cipher
	
	if [[ -f $OutputFile ]]; then
		if [[ $(cat $OutputFile) == $(cat ../$ExpectedOutput) ]]; then
			echo "$LINE: 1"
		else
			echo "$LINE: 0"
		fi
	else
		echo "$LINE: 0"
	fi

	cd ../
done
