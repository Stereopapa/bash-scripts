#!/bin/bash

# Silencing GTK warnings on Kali
exec 2>/dev/null

updateData(){
    if [[ -f weather_data ]]
    then
        rm weather_data
    fi
 
    # API URL for Gdansk coordinates
    url="https://api.open-meteo.com/v1/forecast?latitude=54.3523&longitude=18.6491&current=temperature_2m,relative_humidity_2m,cloud_cover,surface_pressure,wind_speed_10m&daily=temperature_2m_max,temperature_2m_min,precipitation_sum,wind_speed_10m_max&timezone=GMT"
    name="weather_data"
    wget -O $name $url
    
    if [[ -f weather_data ]]
    then
        zenity --info --title "Update" --text "Update successful!"
    else
        zenity --error --title "Update" --text "Update failed!"
    fi
}

menuCurrentWeather(){
    temp=$(cat weather_data | jq -r ".current.temperature_2m")
    tempS="Temperature: $temp °C\n"

    hum=$(cat weather_data | jq -r ".current.relative_humidity_2m")
    humS="Humidity: $hum %\n"

    wspeed=$(cat weather_data | jq -r ".current.wind_speed_10m")
    wspeedS="Wind Speed: $wspeed km/h\n"

    clouds=$(cat weather_data | jq -r ".current.cloud_cover")
    cloudsS="Cloud Cover: $clouds %\n"

    press=$(cat weather_data | jq -r ".current.surface_pressure")
    pressS="Pressure: $press hPa\n"
    
    zenity --info --title "Current Weather" --text "$tempS$humS$wspeedS$cloudsS$pressS" --height 250 --width 300
}

forecastForDay(){
    local i=$1
    tempMax=$(cat weather_data | jq -r ".daily.temperature_2m_max[$i]")
    tempMaxS="Max Temperature: $tempMax °C\n"

    tempMin=$(cat weather_data | jq -r ".daily.temperature_2m_min[$i]")
    tempMinS="Min Temperature: $tempMin °C\n"

    wspeed=$(cat weather_data | jq -r ".daily.wind_speed_10m_max[$i]")
    wspeedS="Max Wind Speed: $wspeed km/h\n"

    precip=$(cat weather_data | jq -r ".daily.precipitation_sum[$i]")
    precipS="Precipitation: $precip mm\n"

    zenity --info --title "Weather Forecast" --text "$tempMaxS$tempMinS$wspeedS$precipS" --height 250 --width 300
}

menuWeatherForecast(){
choice=0
while [ "$choice" != "Exit" ]
do
m1="Today"
m2="Tomorrow"
m3="$(cat weather_data | jq -r '.daily.time[2]')"
m4="$(cat weather_data | jq -r '.daily.time[3]')"
m5="$(cat weather_data | jq -r '.daily.time[4]')"
m6="$(cat weather_data | jq -r '.daily.time[5]')"
m7="$(cat weather_data | jq -r '.daily.time[6]')"
m8="Exit"
MENU=("$m1" "$m2" "$m3" "$m4" "$m5" "$m6" "$m7" "$m8")
choice=$(zenity --list --column="Select Day" "${MENU[@]}" --height 500 --title "7-Day Forecast")

case "$choice" in
    "$m1") forecastForDay 0 ;;
    "$m2") forecastForDay 1 ;;
    "$m3") forecastForDay 2 ;;
    "$m4") forecastForDay 3 ;;
    "$m5") forecastForDay 4 ;;
    "$m6") forecastForDay 5 ;;
    "$m7") forecastForDay 6 ;;
    "$m8") choice="Exit" ;;
esac
done
}

# Main Script Execution
main_choice=0
updateData
while [ "$main_choice" != "Exit" ]
do
m1="Current Weather"
m2="7-Day Forecast"
m3="Update Data"
m4="Exit"
MENU=("$m1" "$m2" "$m3" "$m4")
main_choice=$(zenity --list --column="Main Menu" "${MENU[@]}" --height 400 --title "Weather App Gdansk")

case "$main_choice" in
    "$m1") menuCurrentWeather ;;
    "$m2") menuWeatherForecast ;;
    "$m3") updateData ;;
    "$m4") main_choice="Exit" ;;
esac
done