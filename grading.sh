expected_output=$1
student_output=$2

while read name; do
	git clone https://github.com/CSE2307SP26/$name.git
	cd $name
	git checkout -b "cipher"
	last_commit = $(git rev-list -1 --before="2026-02-12 10:00" cipher)
	git checkout "$last_commit" 

	java Cipher_java
	java Cipher

	if [[ -f "output.txt" ]]
	then 
		if [[ $(cat output.txt) = $(cat expected_output.txt) ]]
			then 
				score=1 
			else 
				score=0 
			fi
		else
			score=0
		fi
	fi 
done
