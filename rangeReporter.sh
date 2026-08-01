#!/bin/bash

<< TaskDetails

make a function that takes range as an argument and gives back all the even numbers in that range

see if there is a range attached to the script as an argument otherwise ask the user for the range range
 

TaskDetails




function evenChecker(){
	if [[ -z $1 ]];
	then
		index=0
	else 
		index=$1

	fi
	if [[ -z $2 ]];
	then 
		lastlimit=100
	else
		lastlimit=$2
	fi
	entrynumber=$(grep -c 'entry number' logs.txt)
	initialentry=0

	echo "entry number $(("$entrynumber"+1))" >> logs.txt
	echo "There are no Odd numbers " >> logs.txt


	while [[ "$index" -le $lastlimit ]];
	do
		if [[ $(("$index" % 2)) == 0 ]];
			then 
				echo "$index"
			else 
				if [[ "$initialentry" -eq 0 ]];
				then
					
					entrylinenumber=$(sed -n -e "/entry number $(("$entrynumber" + 1))$/=" logs.txt);
				        sed -i "$(("$entrylinenumber" + 1))c\The number "$index" is not an Even number $(date)" logs.txt;   
					initialentry=1
				else 
					echo "The number "$index" is not an Even number" $(date) >> logs.txt
				fi
		fi
	    index=$(($index+1))	
	done


}

if [[ -z "$1" && -z "$2" ]];
then
	read -p "Kindly Enter the Starting Range : " startingRange
	read -p "Kindly Enter the Ending Range : " endingRange
	else 
		startingRange=$1
		endingRange=$2
fi
evenChecker "$startingRange" "$endingRange"


