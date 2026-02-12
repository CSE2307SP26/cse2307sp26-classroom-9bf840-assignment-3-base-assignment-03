#!/bin/bash


#Variables

#While reading students keys from redirect
	#clone the repository
	#cd into repository
	#checkout sipher branch
	#find commit just before due date Feb 12 2026 10AM
	#compile sipher.java
	#run cipher program
	#if output files exists
		#if contents of ouput file match contents of expected output
			#score is 1
		#else
			#score is 0
		#Cd back to original directory

#The new command is ./grading.sh expected_output.txt output.txt < student_keys.txt

while read -r student_name; do
	git clone "https://github.com/CSE2307SP26/$student_name.git"
	cd "$student_name"
	git checkout "cipher"

	#Checks to see if the commit is the right date
	git checkout `git rev-list -n 1 --first-parent --before="2026-02-12 10:00" cipher`
	
	#Compiles and runs the java file
	javac Cipher.java
	java Cipher

	#Checks to see if the output matches the expected output
	if [[ -f output.txt ]]
	then
		SGrepOutput=$(cat "output.txt")
		TGrepOutput=$(cat "../expected_output.txt")
		if [[ $SGrepOutput == $TGrepOutput ]]
		then
			printf '\n\n\n'
			echo $student_name
			echo "1"
			printf '\n\n\n'
		else
			printf '\n\n\n'
			echo $student_name
			echo "0"
			printf '\n\n\n'
			fi 
	else
		printf '\n\n\n'
		echo $student_name
		echo "0"
		printf '\n\n\n'
		fi
	#Cds out at the end
	cd ".."
done
echo "Finished"










# Make variables
# Retrieve the filename from arguments
#
# The command we will be using ./grader.sh 237.txt < 237.csv
#
# Use a while loop to read in names via redirection
# 	if directory exists:
#		if password.txt exists for this student
#			grab correct info from the argument file (it uses grep)
#			if correct info matches password.txt contents
#				return full score
#			else:
#				return 2
#		else:
#			return 1
#	else:
#		return 0





#while read -r student_name; do
#	if [[ -d $student_name ]]
#	then
#		if [[ -f $student_name/password.txt ]]
#		then
#			grep_name = grep "$student_name" "$student_name/password.txt"
#			if [[ $grep_pull == $student_name ]]
#			then
#				grep_line = grep -A "$student_name" "$student_name/password.txt"
#				grep_check = grep -A "$student_name" "237.txt"
#				if [[ $grep_line == $grep_check ]]
#				then
#					echo $student_name
#					echo "3"				 
#				else
#					echo $student_name
#					echo "2"
#					fi
#			else
#				echo $student_name
#				echo "2"
#				fi
#		else
#			echo $student_name
#			echo "1"
#			fi
#	else
#		echo $student_name
#		echo "0"
#		fi
#done
#echo "FINISHED"















