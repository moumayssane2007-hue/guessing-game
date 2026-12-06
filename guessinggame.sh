#!/usr/bin/env bash
# File: guessinggame.sh

function ask_guess {
    echo "How many files are in the current directory?"
    read guess
}

echo "Welcome to the Guessing Game!"
file_count=$(ls -1 | wc -l)
ask_guess

while [[ $guess -ne $file_count ]]
do
    if [[ $guess -lt $file_count ]]
    then
        echo "Your guess is too low. Try again."
    else
        echo "Your guess is too high. Try again."
    fi
    ask_guess
done

echo "Congratulations! You guessed the right number of files: $file_count."