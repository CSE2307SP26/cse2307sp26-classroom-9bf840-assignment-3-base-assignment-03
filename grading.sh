#!/bin/bash

expectedFileName="$1"
outputFileName="$2"

while read -r student_key; do
    git clone "https://github.com/CSE2307SP26/$student_key.git" > /dev/null 2>&1
    cd "$student_key"
    git checkout cipher > /dev/null 2>&1

    last_commit_date=$(git log -1 --format=%ct)
    deadline_date=$(date -j -f "%Y-%m-%d %H:%M:%S" "2026-02-12 10:00:00" +%s)
    if [[ $last_commit_date -gt $deadline_date ]]; then
        echo "$student_key: 0"
        cd ..
        rm -rf "$student_key"
        continue
    else
        if [[ -f "Cipher.java" ]]; then
            javac Cipher.java
            if [[ $? -eq 0 ]]; then
                java Cipher > /dev/null 2>&1
                if [[ -f "$outputFileName" ]]; then
                    if diff -q "$outputFileName" "../$expectedFileName" > /dev/null; then
                        echo "$student_key: 1"
                    else
                        echo "$student_key: 0"
                    fi
                else
                    echo "$student_key: 0"
                fi
            else
                echo "$student_key: 0"
            fi
        else
            echo "$student_key: 0"
        fi
    fi
    cd ..
    rm -rf "$student_key"
done

