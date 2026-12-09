#!/bin/bash
#loto skript, mis valjastab 5 erinevat pseudojuhuslikku arvu vahemikus 1-50

ajutine_fail=$(mktemp)

while [ "$(wc -l < "$ajutine_fail")" -lt 5 ]
do
    arv=$((RANDOM % 50 + 1))

    if ! grep -qx "$arv" "$ajutine_fail"
    then
        echo "$arv" >> "$ajutine_fail"
    fi
done


echo "Kuidas soovid tulemust valjastada?"
echo "1 - Kuva terminalis"
echo "2 - Salvesta faili"

read -p "Tee valik (1 või 2): " valik

kuupaev=$(date "+%d.%m.%Y %H:%M:%S")

if [ "$valik" -eq 1 ]
then
    echo
    echo "Lotonumbrid ($kuupaev):"
    cat "$ajutine_fail"

elif [ "$valik" -eq 2 ]
then
    echo "$kuupaev" >> lototulemused.txt
    cat "$ajutine_fail" >> lototulemused.txt
    echo "Tulemused salvestati faili lototulemused.txt"

else
    echo "Vigane valik!"
fi

rm "$ajutine_fail"
