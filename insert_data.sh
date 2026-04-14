#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.
cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  # insert into teams table
    # query existing team
    WINNER_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
    OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
    # if WINNER not found
    if [[ -z $WINNER_ID && $WINNER != "winner" ]]
    then
      # insert to table
      INSERT_WINNER_RESULT=$($PSQL "INSERT INTO teams (name) VALUES ('$WINNER')")
      if [[ $INSERT_WINNER_RESULT = 'INSERT 0 1' ]]
      then
      echo -e "\nSuccessfully add $WINNER to teams table"
      fi
    fi
    # if OPPONENT not found
    if [[ -z $OPPONENT_ID && $OPPONENT != "opponent" ]]
    then
      # insert to table
      INSERT_OPPONENT_RESULT=$($PSQL "INSERT INTO teams (name) VALUES ('$OPPONENT')")
      if [[ $INSERT_OPPONENT_RESULT = 'INSERT 0 1' ]]
      then
      echo -e "\nSuccessfully add $OPPONENT to teams table"
      fi
    fi

  # insert into games table
    # get WINNER_ID and OPPONENT_ID
    WINNER_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
    OPPONENT_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
    # insert to table
    if [[ $WINNER != "winner" && $OPPONENT != "opponent" ]]
    then
    INSERT_GAME_RESULT=$($PSQL "INSERT INTO games (year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES ($YEAR, '$ROUND', $WINNER_ID, $OPPONENT_ID, $WINNER_GOALS, $OPPONENT_GOALS)") 
    fi
    if [[ $INSERT_GAME_RESULT = 'INSERT 0 1' ]]
    then
      echo -e "\nSuccessfully add game $YEAR | $ROUND | $WINNER - $OPPONENT | $WINNER_GOALS - $OPPONENT_GOALS to games table"
    fi

done
