#!/bin/bash

#make var for expected output (arg 1)
PROGRAM_NAME=$1
EXPECTED_OUTPUT=$2
STUDENT_OUTPUT=$3

#make var for student output (arg 2)

DEADLINE="2026-02-12T10:00:00-06:00"

#white reading students keys from redirect
while read STUDENT_KEY
do
	grade=0

	#Clone repo (https://github.com/CSE2307SP26/STUDENT_WUSTL_KEY.git)
	git clone -q "https://github.com/CSE2307SP26/${STUDENT_KEY}.git"

	#cd into it
	if [[ -d "$STUDENT_KEY" ]]
    	then
        	cd "$STUDENT_KEY"

	#checkout cipher branch
        git checkout -q cipher
	
	#find commit before feb 12th 2026 at 10AM CST
	COMMIT=$(git rev-list -1 --before="$DEADLINE" cipher)

	#cimpile Cipher.java
	if [[ -n "$COMMIT" ]]
	then
		git checkout -q "$COMMIT" #-q is quiet	

	#run CIpher program
	javac "$PROGRAM_NAME.java"

	java "$PROGRAM_NAME" > "$STUDENT_OUTPUT"

	#if output exists (See above var)
	if [[ -f "$STUDENT_OUTPUT" ]]
	then
		#if contents match expected
		if diff -q "$STUDENT_OUTPUT" "../$EXPECTED_OUTPUT"
		#Score = 1
		then
			grade=1
		#ELse 
		else
			grade=0
		#Score = 0
		fi
	#Else
	else
		grade=0
	fi
		#$core = 0
	else
		grade=0
	fi
	#Cd back to original dir
	cd ..
	else
		grade=0
	fi
echo "$STUDENT_KEY: $grade"

done
