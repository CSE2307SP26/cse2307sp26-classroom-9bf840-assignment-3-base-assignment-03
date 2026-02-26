#!/bin/bash

EXPECTED=$(cat $1)

while read KEY
do
	GRADE=0
	git clone -q "https://github.com/CSE2307SP26/$KEY.git"
	cd $KEY
	git checkout -q cipher
	SHA=$(git log --max-count=1 --before="2026-02-12 10:00:00 -0600" --format=%H)
	if [[ "$SHA" != "" ]]
	then
		git checkout -q $SHA
		javac Cipher.java
		java Cipher
		if [ -f $2 ]
		then
			OUTPUT=$(cat $2)
			if [[ "$EXPECTED" == "$OUTPUT" ]]
			then
				GRADE=1
			fi
		fi
	fi
	echo "$KEY: $GRADE"
	cd ..
	rm -r $KEY
done
