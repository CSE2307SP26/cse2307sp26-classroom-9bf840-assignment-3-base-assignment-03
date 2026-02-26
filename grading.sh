#!/bin/bash

expected="$1"
output="$2"

while read key
do
repo="https://github.com/CSE2307SP26/WUSTL_${key}.git"
dir="WUSTL_${key}"

echo "==> Grading $key"

git clone "$repo" "$dir" 2>/dev/null
if [ $? -ne 0 ]; then
echo "score $key: 0"
continue
fi

cd "$dir"
git checkout cipher 2>/dev/null
javac Cipher.java 2>/dev/null
java Cipher > "$output" 2>/dev/null

if diff "$output" "$expected" > /dev/null; then
echo "score $key: 1"
else
echo "score $key: 0"
fi

cd ..
done
