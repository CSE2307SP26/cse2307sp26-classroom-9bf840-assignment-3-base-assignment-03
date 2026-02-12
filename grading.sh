EXPECTED_FILE=$1      # expected_output.txt
STUDENT_OUTPUT=$2     # output.txt

while read student_id; do
    echo "Processing: $student_id"

    git clone https://github.com/CSE2307SP26/$student_id.git

    cd $student_id

    git checkout cipher

    commit_hash=$(git log -n 1 --before="2026-02-12 10:00:00 -0600" --format="%H")

    if [ "$commit_hash" = "" ]; then
        echo "$student_id 0"
        cd ..
        rm -rf $student_id
        continue
    fi

    git checkout $commit_hash

    javac Cipher.java
    java Cipher > $STUDENT_OUTPUT

    diff_result=$(diff $STUDENT_OUTPUT ../$EXPECTED_FILE)

    if [ "$diff_result" = "" ]; then
       echo "$student_id 1"
    else
       echo "$student_id 0"
    fi

done

