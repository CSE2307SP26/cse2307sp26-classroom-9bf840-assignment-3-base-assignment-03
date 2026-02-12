EXPECTED_OUTPUT="$1"
OUTPUT_FILE="$2"
DEADLINE="2026-02-12T10:00:00-06:00"

while read -r student; do
    # Skip empty lines
    if [ -z "$student" ]; then
        continue
    fi

    REPO_URL="https://github.com/CSE2307SP26/${student}.git"

    # Clone the student's repository
    git clone "$REPO_URL" "$student" > /dev/null 2>&1

    # Check if clone was successful
    if [ ! -d "$student" ]; then
        echo "$student 0"
        continue
    fi

    cd "$student"

    # Checkout the cipher branch
    git checkout cipher > /dev/null 2>&1

    if [ $? -ne 0 ]; then
        cd ..
        echo "$student 0"
        continue
    fi

    # Use git log to check if there are any commits before the deadline
    ON_TIME_COMMIT=$(git log --before="$DEADLINE" -1 --format="%H" 2>/dev/null)

    if [ -z "$ON_TIME_COMMIT" ]; then
        # No commits before deadline — student gets 0
        cd ..
        echo "$student 0"
        continue
    fi

    # Checkout the last commit before the deadline
    git checkout "$ON_TIME_COMMIT" > /dev/null 2>&1

    # Check if Cipher.java exists
    if [ ! -f "Cipher.java" ]; then
        cd ..
        echo "$student 0"
        continue
    fi

    # Compile Cipher.java
    javac Cipher.java > /dev/null 2>&1

    if [ $? -ne 0 ]; then
        cd ..
        echo "$student 0"
        continue
    fi

    # Run the compiled Java program
    java Cipher > /dev/null 2>&1

    # Check if the output file exists
    if [ ! -f "$OUTPUT_FILE" ]; then
        cd ..
        echo "$student 0"
        continue
    fi

    # Compare the output with expected output
    if diff -q "$OUTPUT_FILE" "../$EXPECTED_OUTPUT" > /dev/null 2>&1; then
        echo "$student 1"
    else
        echo "$student 0"
    fi

    cd ..

done
