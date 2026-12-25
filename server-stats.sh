#!/bin/bash

echo -e "Скрипт предназначен для анализа производительности сервера.\n"

echo "######################"
echo "Общая загрузка ЦП"
vmstat 1 2 | tail -1 | awk '{print 100 - $15 "%"}'
echo "######################"

echo -e "\n######################"
echo "Общее использование памяти(свободная и используемая)"
gb=$((1024*1024))
free -k | awk -v gb="$gb" 'NR==2{printf "Total: " "%.2f GB\n", $2/gb}'
free -k | awk -v gb="$gb" 'NR==2{printf "Used: " "%.2f GB(%.1f%%)\n", $3/gb, $3/$2*100}'
free -k | awk -v gb="$gb" 'NR==2{printf "Free: " "%.2f GB(%.1f%%)", $4/gb, $4/$2*100}'
echo -e "\n######################"

echo -e "\n######################"
echo "Общее использование диска(свободная и используемая)"
df / | awk -v gb="$gb" 'NR==2{printf "Total: " "%.2f GB\n", $2/gb}'
df / | awk -v gb="$gb" 'NR==2{printf "Used: " "%.2f GB(%.1f%%)\n", $3/gb, $3/$2*100}'
df / | awk -v gb="$gb" 'NR==2{printf "Free: " "%.2f GB(%.1f%%)\n", $4/gb, $4/$2*100}'
echo -e "######################\n"