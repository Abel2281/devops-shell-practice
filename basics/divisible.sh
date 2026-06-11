#!/bin/bash

##############################################
# Author: Abel S Mathew
# Date: 11th-June-2026
#
# This checks if a number is divisible by 3 or 5 but not by 15 
##############################################

read -p "Enter the number : " num

if ((num % 3 == 0 || num % 5 == 0 && num % 15 != 0))
then
	echo "Number is divisble by 3 or 5 but not by 15"
else
	echo "Divisiblity condition not satisfied"
fi
