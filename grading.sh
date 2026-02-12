#!/bin/bash

EXPECTEDOUTPUT= cat $1
OUTPUT=$2

while read STUDENTKEY ; do

	SCORE=0
	BRANCH="cipher"
	COMMIT=`git rev-list -n 1 --first-parent --before="2026-02-12 10:00:00" $BRANCH`
	FILE="Cipher"

	git clone -q https://github.com/CSE2307SP26/$STUDENTKEY.git

	cd $STUDENTKEY
	git checkout -q $BRANCH
	git checkout -q $COMMIT
	
	javac $FILE.java
	java $FILE
	
	if [[ -f output.txt ]] ; then
		RESJAVA = cat output.txt
		
		if [[ $RESJAVA == $EXPECTEDOUTPUT ]]  ; then
						SCORE=1
				fi
	fi
	
	cd ..
	
	echo "$STUDENTKEY: $SCORE"

done