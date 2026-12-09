#!/bin/bash
#skript, mis lahendab ruutvorrandi kujul ax2+bx+c=0
export LC_ALL=C

# Kontrollime argumentide arvu
if [ "$#" -ne 3 ]; then
    echo "Viga! Sisesta kolm kordajat: A, B ja C."
    echo "Naide: ./ruut.sh 1 -3 2"
    exit 1
fi

# Salvestame kordajad
A=$1
B=$2
C=$3

# Kontrollime, et kordajad oleksid arvud
for kordaja in "$A" "$B" "$C"
do
    if ! [[ "$kordaja" =~ ^-?[0-9]+([.][0-9]+)?$ ]]; then
        echo "Viga! Kordajad peavad olema arvud."
        exit 1
    fi
done

# Kontrollime, et A ei oleks null
if [ "$(echo "$A == 0" | bc -l)" -eq 1 ]; then
    echo "Viga! A ei tohi olla 0."
    exit 1
fi

# Arvutame diskriminandi
D=$(echo "$B * $B - 4 * $A * $C" | bc -l)

echo "Diskriminant D = $D"

# Kontrollime diskriminandi vaartust
if [ "$(echo "$D < 0" | bc -l)" -eq 1 ]; then

    echo "Reaalarvulised lahendid puuduvad."

elif [ "$(echo "$D == 0" | bc -l)" -eq 1 ]; then

    # Uks lahend
    X=$(echo "scale=10; -($B) / (2 * $A)" | bc -l)

    printf "Lahend: x = %.5f\n" "$X"

else

    # Kaks lahendit
    X1=$(echo "scale=10; (-($B) + sqrt($D)) / (2 * $A)" | bc -l)
    X2=$(echo "scale=10; (-($B) - sqrt($D)) / (2 * $A)" | bc -l)
    
    printf "Esimene lahend: x1 = %.5f\n" "$X1"
    printf "Teine lahend: x2 = %.5f\n" "$X2"
fi

