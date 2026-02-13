#!/bin/bash

EXPECTED_OUTPUT=$1
OUTPUT_FILE_NAME=$2
DEADLINE="2026-02-12 10:00:00"

while read STUDENT_KEY
do
    REPO_URL="https://github.com/CSE2307SP26/$STUDENT_KEY.git"

    if [ ! -d "$STUDENT_KEY" ]; then
        git clone "$REPO_URL"
    fi

    if [ ! -d "$STUDENT_KEY" ]; then
        echo "$STUDENT_KEY: 0"
        continue
    fi

    cd "$STUDENT_KEY"

    git checkout cipher

    LAST_COMMIT=$(git rev-list -1 --before="$DEADLINE" cipher)

    if [ -z "$LAST_COMMIT" ]; then
        echo "$STUDENT_KEY: 0"
        cd ..
        continue
    fi

    git checkout "$LAST_COMMIT"

    if [ ! -f "Cipher.java" ]; then
        echo "$STUDENT_KEY: 0"
        cd ..
        continue
    fi

    javac Cipher.java
    if [ $? -ne 0 ]; then
        echo "$STUDENT_KEY: 0"
        cd ..
        continue
    fi

    java Cipher

    if [ ! -f "$OUTPUT_FILE_NAME" ]; then
        echo "$STUDENT_KEY: 0"
        cd ..
        continue
    fi

    diff "$OUTPUT_FILE_NAME" "../$EXPECTED_OUTPUT"

    if [ $? -eq 0 ]; then
        echo "$STUDENT_KEY: 1"
    else
        echo "$STUDENT_KEY: 0"
    fi

    cd ..

done

