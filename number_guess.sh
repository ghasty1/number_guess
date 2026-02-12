#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read USERNAME

# Get user data from database
PLAYER_DETAILS=$($PSQL "SELECT user_id, username FROM users WHERE username='$USERNAME'")

if [[ -z $PLAYER_DETAILS ]]
then
  # New user
  INSERT_USER=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")
  PLAYER_DETAILS=$($PSQL "SELECT user_id, username FROM users WHERE username='$USERNAME'")
  IFS="|" read -r PLAYER_ID PLAYER_NAME <<< "$PLAYER_DETAILS"
  echo "Welcome, $PLAYER_NAME! It looks like this is your first time here."
else
  # Returning user
  IFS="|" read -r PLAYER_ID PLAYER_NAME <<< "$PLAYER_DETAILS"
  
  # Get game statistics
  GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM games WHERE user_id=$PLAYER_ID")
  BEST_GAME=$($PSQL "SELECT MIN(guesses) FROM games WHERE user_id=$PLAYER_ID")
  
  echo "Welcome back, $PLAYER_NAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

# Generate secret number
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
GUESS_COUNTER=0

# Initial prompt
echo "Guess the secret number between 1 and 1000:"
read GUESS

# Guessing loop
while true
do
  # Check if input is an integer
  if [[ ! $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    read GUESS
  else
    # Valid integer - increment counter
    ((GUESS_COUNTER++))
    
    # Check the guess
    if (( GUESS > SECRET_NUMBER ))
    then
      echo "It's lower than that, guess again:"
      read GUESS
    elif (( GUESS < SECRET_NUMBER ))
    then
      echo "It's higher than that, guess again:"
      read GUESS
    else
      # Correct guess
      echo "You guessed it in $GUESS_COUNTER tries. The secret number was $SECRET_NUMBER. Nice job!"
      
      # Save game to database
      INSERT_GAME=$($PSQL "INSERT INTO games(user_id, guesses) VALUES($PLAYER_ID, $GUESS_COUNTER)")
      
      break
    fi
  fi
done