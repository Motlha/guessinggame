#!/usr/bin/env bash
# guessinggame.sh - guess how many files are in the current directory

# Count the regular files (including hidden ones) in the current directory
function count_files {
	find . -maxdepth 1 -type f | wc -l
}

# Return success only if the argument is a whole, non-negative number
function is_number {
	[[ $1 =~ ^[0-9]+$ ]]
}

answer=$(count_files)
guess=-1

echo "Welcome to the guessing game!"
echo "How many files are in the current directory?"

while [[ $guess -ne $answer ]]
do
	read -p "Enter your guess: " input

	if ! is_number "$input"
	then
		echo "Please enter a whole number."
		continue
	fi

	guess=$input

	if [[ $guess -lt $answer ]]
	then
		echo "Your guess is too low. Try again."
	elif [[ $guess -gt $answer ]]
	then
		echo "Your guess is too high. Try again."
	fi
done

echo "Congratulations! $answer is correct. You guessed it!"
