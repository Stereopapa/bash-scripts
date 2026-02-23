#!/bin/bash

choice=0
while [ $choice != 7 ]
do
echo "1. File name: $NAME"
echo "2. Directory: $DIRECTORY"
echo "3. Larger than: $LARGER"
echo "4. Smaller than: $SMALLER"
echo "5. Content: $CONTENT"
echo "6. Search: " 
echo "7. Exit: " 

read choice
clear
case "$choice" in
    
    1)read NAME
        SEARCH_NAME="-name $NAME"
    if [ -z "$NAME" ]
    then
         SEARCH_NAME=""
    fi
     ;;
    2)read DIRECTORY
     SEARCH_DIRECTORY="${DIRECTORY}"
     if [ -z "$DIRECTORY" ]
         then
        SEARCH_DIRECTORY=""
         fi
            ;;
    3)read LARGER
    SEARCH_LARGER="-size +${LARGER}c"
    if [ -z "$LARGER" ]
    then
        SEARCH_LARGER=""
    fi
            ;;
    4)read SMALLER
    SEARCH_SMALLER="-size -${SMALLER}c"
    if [ -z "$SMALLER" ]
    then
        SEARCH_SMALLER=""
    fi
            ;;
    5)read CONTENT
    SEARCH_CONTENT="-exec grep -l $CONTENT {} +"
    if [ -z "$CONTENT" ]
    then
        SEARCH_CONTENT=""
    fi
            ;;
    6)results=$(find $SEARCH_DIRECTORY -type f $SEARCH_NAME $SEARCH_LARGER $SEARCH_SMALLER $SEARCH_CONTENT)
    if [ -z "$results" ]; then
    echo "No such file found"
    else
    echo "File found: $results"
    fi
    ;;
    7) choice=7
       ;;
esac

done