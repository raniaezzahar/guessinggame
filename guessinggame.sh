#!/usr/bin/env bash

function count_files {
    local count=$(ls -1A | wc -l)
    echo "$count"
}

function guessing_game {
    local correct=$(count_files)

    while true
    do
        echo "How many files are in the current directory?"
        read guess

        if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
            echo "Please enter a valid number."
        elif [[ $guess -lt $correct ]]; then
            echo "Too low! Try again."
        elif [[ $guess -gt $correct ]]; then
            echo "Too high! Try again."
        else
            echo "Congratulations! You guessed correctly!"
            break
        fi
    done
}

guessing_game