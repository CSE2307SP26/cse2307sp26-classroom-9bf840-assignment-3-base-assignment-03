#!/bin/bash


while read NAME
do
	
	git clone https://github.com/CSE2307SP26/$NAME.git

	cd $NAME

	git checkout cipher

	git checkout `git rev-list -n 1 --before="2026-02-12 10:00" Cipher`

	javac Cipher.java

	java Cipher

	if [[ -f output.txt ]]
	then
		OUTPUT=$(cat output.txt)
		EXPECT=$(cat expected_output.txt)

		if [[ $OUTPUT=$EXPECT ]]
		then
			echo $NAME"'s core is 1"
		else
			echo $NAME"'s score is 0"
		fi

	else
		echo $NAME"'s score is 0"
	fi

	cd ..

done


