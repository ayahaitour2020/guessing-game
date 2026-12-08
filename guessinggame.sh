```bash
#!/usr/bin/env bash

# Function to count files in the current directory
function count_files {
    find . -maxdepth 1 -type f | wc -l
}

# Get the correct number of files
number=$(count_files)

# Welcome message
echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

# Initialize the guess variable
guess=0

# Continue until the correct answer is entered
while [[ $guess -ne $number ]]
do
    read -p "Enter your guess: " guess

    if [[ $guess -lt $number ]]
    then
        echo "Your guess is too low. Try again!"
    elif [[ $guess -gt $number ]]
    then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! You guessed correctly!"
    fi
done

echo "Game over. Thanks for playing!"
```
