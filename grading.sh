#!/usr/bin/env bash

set -u
IFS=$'\n\t'

if [[ $# -ne 2 ]]; then
  echo "Usage: $0 <expected_output_file> <student_output_filename>" >&2
  exit 1
fi

EXPECTED_FILE="$1"
STUDENT_OUTPUT_FILE="$2"

if [[ ! -f "$EXPECTED_FILE" ]]; then
  echo "Error: expected output file '$EXPECTED_FILE' not found." >&2
  exit 1
fi

EXPECTED_ABS="$(cd "$(dirname "$EXPECTED_FILE")" && pwd)/$(basename "$EXPECTED_FILE")"


DEADLINE="2026-02-12 10:00:00 -0600"


WORKDIR="$(mktemp -d)"
trap 'rm -rf "$WORKDIR"' EXIT


while IFS= read -r KEY || [[ -n "$KEY" ]]; do
 KEY="${KEY%$'\r'}"

 [[ -z "$KEY" ]] && continue

 GRADE=0
 REPO_URL="https://github.com/CSE2307SP26/${KEY}.git"
 REPO_DIR="${WORKDIR}/${KEY}"

 if ! git clone -q "$REPO_URL" "$REPO_DIR" >/dev/null 2>&1; then
   echo "${KEY} ${GRADE}"
   continue
 fi



 pushd "$REPO_DIR" >/dev/null || { echo "${KEY} ${GRADE}"; continue; }


 if git show-ref --verify --quiet refs/remotes/origin/cipher; then
   git checkout -q -B cipher origin/cipher >/dev/null 2>&1 || {
     popd >/dev/null
     echo "${KEY} ${GRADE}"
     continue
   }
 else
   popd >/dev/null
   echo "${KEY} ${GRADE}"
   continue
 fi



 COMMIT="$(git rev-list -1 --before="$DEADLINE" cipher 2>/dev/null)"


 if [[ -z "$COMMIT" ]]; then
   popd >/dev/null
   echo "${KEY} ${GRADE}"
   continue
 fi

 if ! git checkout -q "$COMMIT" >/dev/null 2>&1; then
   popd >/dev/null
   echo "${KEY} ${GRADE}"
   continue
 fi

 if [[ ! -f "Cipher.java" ]]; then
   popd >/dev/null
   echo "${KEY} ${GRADE}"
   continue
 fi


 rm -f "$STUDENT_OUTPUT_FILE"
 if javac Cipher.java >/dev/null 2>&1 && java Cipher >/dev/null 2>&1; then
   if [[ -f "$STUDENT_OUTPUT_FILE" ]] && diff -q "$EXPECTED_ABS" "$STUDENT_OUTPUT_FILE" >/dev/null 2>&1; then
     GRADE=1
   fi
 fi

 popd >/dev/null
 echo "${KEY} ${GRADE}"
done


