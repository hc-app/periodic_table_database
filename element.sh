#! /bin/bash
# Periodic Table Database Shell Script
# Display detail about elements from the periodic table database

# Script ran without argument
if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
else

  # PSQL database query
  # elements :  atomic_number | symbol |   name  
  # properties :  atomic_number |   type    | atomic_mass | melting_point_celsius | boiling_point_celsius | type_id 
  # types :  type_id |   type   
  PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"


  # Validate user input
  RESULT=''
  FIELD=''
  if [[ $1 =~ ^[0-9]+$ ]]
  then
    RESULT=$($PSQL "SELECT atomic_number FROM elements WHERE atomic_number='$1';")
    FIELD='atomic_number'

  elif [[ $1 =~ ^[A-Za-z]{1,2}$ ]]
  then
    RESULT=$($PSQL "SELECT symbol FROM elements WHERE symbol='$1';")
    if [[ ! -z RESULT ]]
    then
      FIELD='symbol'
    fi

  elif [[ $1 =~ ^[A-Za-z]{3,}$ ]]
  then
     RESULT=$($PSQL "SELECT name FROM elements WHERE name='$1';")     
     if [[ ! -z RESULT ]]
     then
       FIELD='name'
     fi

  fi

  
  # Query from an user input that isn't in the database
  if [[ -z $RESULT ]]
  then
    echo "I could not find that element in the database."
  else

  # Query from a user input with element in database

    # Query database and store result in variables
    if [[ $FIELD == 'atomic_number' ]]
    then

      $PSQL "SELECT atomic_number, type, atomic_mass, melting_point_celsius, boiling_point_celsius, symbol, name 
      FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id) 
      WHERE atomic_number=$1;" | while IFS='|' read ATOMIC_NUMBER TYPE ATOMIC_MASS MELTING_POINT BOILING_POINT SYMBOL NAME
      do
        # Display output from variables
        echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."

      done

    elif  [[ $FIELD == 'symbol' ]]
    then

      $PSQL "SELECT atomic_number, type, atomic_mass, melting_point_celsius, boiling_point_celsius, symbol, name 
      FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id) 
      WHERE symbol='$1';" | while IFS='|' read ATOMIC_NUMBER TYPE ATOMIC_MASS MELTING_POINT BOILING_POINT SYMBOL NAME
      do
        # Display output from variables
        echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."

      done

    elif  [[ $FIELD == 'name' ]]
    then
      $PSQL "SELECT atomic_number, type, atomic_mass, melting_point_celsius, boiling_point_celsius, symbol, name 
      FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id) 
      WHERE name='$1';" | while IFS='|' read ATOMIC_NUMBER TYPE ATOMIC_MASS MELTING_POINT BOILING_POINT SYMBOL NAME
      do
        # Display output from variables
        echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."

      done

    fi
  fi
fi