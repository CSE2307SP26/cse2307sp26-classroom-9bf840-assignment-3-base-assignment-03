#!/bin/bash

Expected_output=$1
Output_file=$2
Deadline="2026-02-12 10:00:00"

while read x
do
	Grade=0
        git clone https://github.com/CSE2307SP26/$x.git > /dev/null 2>&1

    if [ -d "$x" ]; then

        cd "$x"

        if git checkout cipher > /dev/null 2>&1; then

            COMMIT=$(git rev-list -1 --before="$Deadline" cipher)

            if [ "$COMMIT" != "" ]; then

                git checkout "$COMMIT" > /dev/null 2>&1

                if javac Cipher.java > /dev/null 2>=1; then
                    java Cipher > "$Output_file" 2> /dev/null 2>&1

                    if diff "$Output_file" "../$Expected_output" > /dev/null 2>=1; then
                        Grade=1
                    fi

                fi
            fi
        fi

        cd ..
        rm -rf "$x"
    fi

    echo "$x $Grade"

done

