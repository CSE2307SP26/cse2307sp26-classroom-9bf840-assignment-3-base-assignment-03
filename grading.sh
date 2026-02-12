Last login: Thu Feb 12 13:08:28 on ttys000
(base) nataliajamula@Natalias-MacBook-Pro ~ % cd /Users/nataliajamula/Desktop/CSE2307/scriptingAssignment
(base) nataliajamula@Natalias-MacBook-Pro scriptingAssignment % vim 237.txt
(base) nataliajamula@Natalias-MacBook-Pro scriptingAssignment % vim grader.sh  















#!/bin/bash
SCORE=$1
FILENAME=$2



while read LINE
do
	git clone https://github.com/CSE2307SP26/$LINE.git
	cd $LINE
	git checkout cipher
	git checkout 'master@{2026-02-12 10:00:00}'
	javac Cipher.java
	java Cipher
                        if [[ -f $2 ]]
                                then
                                        if [[ $(cat $2 == $../$1 ]]
                                                then
                                                SCORE=1
                                        else
                                                SCORE=0
                                        fi
                        else
                                SCORE=0
                        fi
	cd ..
	rm -rf $LINE
done


