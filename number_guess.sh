#!/bin/bash
# It's a game about... You guessed it! Guessing the number.
PSQL="psql --username=freecodecamp --dbname=guessing_game -t --no-align -q -c"
R=$(( (RANDOM % (1000 - 1 + 1)) + 1 ))
NUMBER_OF_GUESSES=1
echo -e "\n~~ Number Guessing Game ~~\n"
echo -e "\nEnter your username:"
read USERNAME

while ! [[ -n $USERNAME && ${#USERNAME} -le 22 ]]
do
  echo "It seems that you forgot to put in something or it's over 22 characters. Please try again."
  read USERNAME
done

# ===========================================================================================================
INSERT_FUNCTION() {
  if [[ $1 == 'players' ]]
  then
    $PSQL "INSERT INTO players(username) VALUES('$2');"
  elif [[ $1 == 'games' ]]
  then
    $PSQL "INSERT INTO game_sessions(number_of_guesses, player_id) VALUES($2,$3);"
  fi
}

GUESS_THE_NUMBER() {
  if [[ $1 =~ ^[0-9]+$ ]]
  then
    if (( $1 == R ))
    then
    PLAYER_ID=$($PSQL "SELECT player_id FROM players WHERE username ILIKE '$USERNAME';")
    echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $R. Nice job!"
    INSERT_FUNCTION games $NUMBER_OF_GUESSES $PLAYER_ID
    exit 0
    elif (( $1 > R ))
    then
      (( NUMBER_OF_GUESSES++ ))
      echo "It's lower than that, guess again:"
    elif (( $1 < R ))
    then
      (( NUMBER_OF_GUESSES++ ))
      echo "It's higher than that, guess again:"
    fi
  else
    echo "That is not an integer, guess again:"
    echo "HOE ASS NIGUH!"
  fi
}

START_GAME() {
  while :
  do
    read GUESS
    GUESS_THE_NUMBER $GUESS
  done
}

#=====================================================================================================

GET_USER_RESULT=$($PSQL "SELECT username FROM players WHERE username ILIKE '$USERNAME';")

if ! [[ -z "$GET_USER_RESULT" ]]
then
  
  GAMES_PLAYED=$($PSQL "SELECT COUNT(game_id) from players FULL JOIN game_sessions ON players.player_id = game_sessions.player_id WHERE username ILIKE '$USERNAME';")
  BEST_GAME=$($PSQL "SELECT MIN(number_of_guesses) from players FULL JOIN game_sessions ON players.player_id = game_sessions.player_id WHERE username ILIKE '$USERNAME';")
  
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
  echo "Guess the secret number between 1 and 1000:"
  START_GAME
else
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  INSERT_FUNCTION players "$USERNAME"
  echo "Guess the secret number between 1 and 1000:"
  START_GAME
fi