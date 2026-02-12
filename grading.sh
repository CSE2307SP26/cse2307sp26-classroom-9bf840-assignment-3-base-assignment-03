#!/bin/bash

#make variable for expected output (argument 1)
EXPECTED_OUTPUT="$1"
#make variable for student output (argument 2)
STUDENT_OUTPUT="$2"

#while reading students keys from redirect
while read -r STUDENT_KEY; do
    #clone the repository(https://github.com/CSE2307SP26/WUSTL_KEY.git) (change wustl key)
    git clone "https://github.com/CSE2307SP26/${STUDENT_KEY}.git" "$STUDENT_KEY" > /dev/null 2>&1

    #cd into the repository
    cd "$STUDENT_KEY"

    #checkout cipher branch (asssume it exists)
    git checkout cipher > /dev/null 2>&1

    #find commmit just before due date(using git checkout)
    LAST_COMMIT=$(git log --before="2026-02-12T10:00:00-06:00" -1 --format="%H")
    git checkout "$LAST_COMMIT" > /dev/null 2>&1

    #Compile cipher.java (assume this file will exist)
    javac Cipher.java
    #run cipher program 
    java Cipher > /dev/null 2>&1

    #if output file exists(see above variable)
    if [ -f "$STUDENT_OUTPUT" ]; then
        #if contents of output file match contents of expected out 
        if diff -q "$STUDENT_OUTPUT" "../$EXPECTED_OUTPUT" > /dev/null 2>&1; then
            #score is 1
            SCORE=1
        else
            #score is 0
            SCORE=0
        fi
    else
        #score is 0
        SCORE=0
    fi

    #print student's grade
    echo "$STUDENT_KEY $SCORE"

    # cd back to orginal directory
    cd ..
    #clean up cloned repo
    rm -rf "$STUDENT_KEY"
done
