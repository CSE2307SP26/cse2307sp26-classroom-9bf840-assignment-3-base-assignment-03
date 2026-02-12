#!/bin/bash

FILE=$1 

while read NAME  
do 
	if [[ -d $NAME ]]
	then
		if [[ -f "$NAME/password.txt" ]]
		then
			READ=(grep $NAME $FILE/password.txt)   
			if [[ $READ==(cat $NAME/password.txt) ]]
			then 
				echo "$NAME grade = 3"
			else
				echo "$NAME grade = 2"
			fi				
		else
			echo "$NAME grade = 1"
		fi
	else 
		echo "$NAME grade = 0"
	fi
done


