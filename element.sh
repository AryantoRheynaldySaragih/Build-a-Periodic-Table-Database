#!/bin/bash
# Script final version

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

ARG=$1

# Jika tidak ada argumen
if [[ -z $ARG ]]; then
  echo "Please provide an element as an argument."
  exit
fi

# Jika argumen angka → atomic_number
if [[ $ARG =~ ^[0-9]+$ ]]; then
  ELEMENT=$($PSQL "SELECT e.atomic_number || '|' || e.name || '|' || e.symbol || '|' || t.type || '|' || p.atomic_mass || '|' || p.melting_point_celsius || '|' || p.boiling_point_celsius FROM elements e JOIN properties p USING(atomic_number) JOIN types t USING(type_id) WHERE e.atomic_number = $ARG;")
else
  # Argumen teks → symbol atau name
  ELEMENT=$($PSQL "SELECT e.atomic_number || '|' || e.name || '|' || e.symbol || '|' || t.type || '|' || p.atomic_mass || '|' || p.melting_point_celsius || '|' || p.boiling_point_celsius FROM elements e JOIN properties p USING(atomic_number) JOIN types t USING(type_id) WHERE e.symbol ILIKE '$ARG' OR e.name ILIKE '$ARG';")
fi

# Jika tidak ditemukan
if [[ -z $ELEMENT ]]; then
  echo "I could not find that element in the database."
  exit
fi

# Parse hasil query
IFS="|" read ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELTING BOILING <<< "$ELEMENT"

# Tampilkan hasil
echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
# comment
# minor comment 1
# minor comment 2
# minor comment 3
# minor comment 4
# minor comment 1
# minor comment 2
# minor comment 3
# minor comment 4
# minor comment 1
# minor comment 2
# minor comment 3
# minor comment 4
