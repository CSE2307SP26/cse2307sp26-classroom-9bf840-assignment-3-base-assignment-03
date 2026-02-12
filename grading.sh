#!/bin/bash

expected_output="$1"
student_output="$2"
deadline="2026-02-12 10:00:00"

while read student_key
do
    score=0

    git clone "https://github.com/CSE2307SP26/${student_key}.git"

    if [ -d "$student_key" ]; then
        cd "$student_key"

        git checkout cipher

        commit_hash=$(git rev-list -1 --before="$deadline" cipher)

        if [ "$commit_hash" ]; then
            git checkout "$commit_hash"

            javac Cipher.java

            if [ $? -eq 0 ]; then
                java Cipher

                if [ -f "$student_output" ]; then
                    diff "$student_output" "../$expected_output"

                    if [ $? -eq 0 ]; then
                        score=1
                    else
                        score=0
                    fi

                else
                    score=0
                fi

            else
                score=0
            fi

        else
            score=0
        fi

        cd ..
    else
        score=0
    fi

    echo "$student_key $score"

done
