#!/bin/bash
# guessinggame.sh - a game where the user guesses how many files are in this directory

# Counts the files in the current directory (hidden files are not counted)
count_files() {
  ls -1 | wc -l
}

number_of_files=$(count_files)

echo "Welcome to the guessing game!"
echo "How many files are in the current directory?"
echo "Type your guess and press Enter."

while true
do
  read -p "Your guess: " guess || exit 1

  # Only whole numbers are allowed
  if ! [[ "$guess" =~ ^[0-9]+$ ]]
  then
    echo "Please enter a whole number."
  elif [ "$guess" -lt "$number_of_files" ]
  then
    echo "Too low! Try again."
  elif [ "$guess" -gt "$number_of_files" ]
  then
    echo "Too high! Try again."
  else
    echo "Congratulations! You guessed it. There are $number_of_files files in this directory."
    break
  fi
done
