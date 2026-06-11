#!/bin/bash


#############################################
# Author: Abel S Mathew
# Date: 11th-June-2026
# This inputs a number and checks if the number is odd or even and prints it
#############################################

#Input the number to a variable named num
read -p "Enter a number: " num

if (( num % 2 == 0 ))
then
    echo "Even"
else
    echo "Odd"
fi
