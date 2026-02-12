#!/bin/bash

EXPECTEDOUTPUT=$1
STUDENTOUTPUT=$2

while read LINE
do
STUDENTKEY=$LINE
git clone https://github.com/CSE2307SP26/$STUDENTKEY.git
cd $STUDENTKEY/
git checkout cipher
git checkout 'cipher@{2026-02-12 10:00:00}'
javac Cipher.java
java Cipher
if [[ -f $STUDENTOUTPUT ]]
then
	if [[ $(cat $EXPECTEDOUTPUT)==$(cat $STUDENTOUTPUT) ]]
	then
		echo $STUDENTKEY "Score: 1"
	else
		echo $STUDENTKEY "Score: 0"
	fi
else
	echo $STUDENTKEY "Score: 0"
fi

cd ..
done
