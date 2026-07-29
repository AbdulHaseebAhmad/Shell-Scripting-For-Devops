#!/bin/bash



num=0

while [[ $num -le 5 ]]
do
	echo before increment number is $num
	num=$(( num+1 ))
	echo after increment number is $num
	
done


