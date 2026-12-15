#!/bin/bash

# Returns the number of files in the current directory
function count_files {
  ls -1 | wc -l
}

correct=$(count_files)
guess=-1

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while [[ $guess -ne $correct ]]
do
  read -p "Enter your guess: " guess

  if ! [[ $guess =~ ^[0-9]+$ ]]
  then
    echo "Please enter a whole number."
    guess=-1
  elif [[ $guess -lt $correct ]]
  then
    echo "Too low! Try again."
  elif [[ $guess -gt $correct ]]
  then
    echo "Too high! Try again."
  else
    echo "Congratulations! You guessed correctly."
  fi
done
