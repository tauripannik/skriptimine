#!/bin/bash
#onnenumbrid vahemikus 1000-9999

for ((algne_arv=1000; algne_arv<=9999; algne_arv++))
do
    arv=$algne_arv

    while [ $arv -gt 9 ]
    do
        summa=0

        while [ $arv -gt 0 ]
        do
            number=$((arv % 10))
            summa=$((summa + number))
            arv=$((arv / 10))
        done

        arv=$summa
    done

    if [ $arv -eq 7 ]
    then
        echo $algne_arv
    fi
done
