#!/bin/bash

exec 2>/dev/null

choice=0
while [ "$choice" != 7 ]
do
m1="1. File name: $NAME"
m2="2. Directory: $DIRECTORY"
m3="3. Larger than: $LARGER"
m4="4. Smaller than: $SMALLER"
m5="5. Content: $CONTENT"
m6="6. Search" 
m7="7. Exit" 

MENU=("$m1" "$m2" "$m3" "$m4" "$m5" "$m6" "$m7")
# Display graphical menu
choice=$(zenity --list --column="Search Options" "${MENU[@]}" --height 500 --title "File Finder")

case "$choice" in
    "$m1")NAME=$(zenity --entry --title "Search" --text "Enter file name: ")
        SEARCH_NAME="-name $NAME"
        if [ -z "$NAME" ]
        then
            SEARCH_NAME=""
        fi
    ;;

    "$m2")DIRECTORY=$(zenity --entry --title "Search" --text "Enter directory path: ")
    SEARCH_DIRECTORY="${DIRECTORY}"
    if [ -z "$DIRECTORY" ]
    then
        SEARCH_DIRECTORY=""
    fi
    ;;

    "$m3")LARGER=$(zenity --entry --title "Search" --text "Enter minimum size (bytes): ")
    SEARCH_LARGER="-size +${LARGER}c"
    if [ -z "$LARGER" ]
    then
        SEARCH_LARGER=""
    fi
    ;;

    "$m4")SMALLER=$(zenity --entry --title "Search" --text "Enter maximum size (bytes): ")
    SEARCH_SMALLER="-size -${SMALLER}c"
    if [ -z "$SMALLER" ]
    then
        SEARCH_SMALLER=""
    fi
    ;;

    "$m5")CONTENT=$(zenity --entry --title "Search" --text "Enter file content to find: ")
    # Fix: Added quotes to handle spaces in content
    SEARCH_CONTENT="-exec grep -l \"$CONTENT\" {} +"
    if [ -z "$CONTENT" ]
    then
        SEARCH_CONTENT=""
    fi
    ;;

    "$m6")results=$(find $SEARCH_DIRECTORY -type f $SEARCH_NAME $SEARCH_LARGER $SEARCH_SMALLER $SEARCH_CONTENT)
    if [ -z "$results" ]
    then
        zenity --info --title "No Results" --text "No such file found." --width 320
    else
        # Fix: Now it actually SHOWS the results in the window
        echo "$results" | zenity --text-info --title "Files Found" --width 400 --height 300
    fi
    ;;

    "$m7") choice=7
     ;;
esac

done