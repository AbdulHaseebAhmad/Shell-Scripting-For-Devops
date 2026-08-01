#!/bin/bash

<< comment
 For Loop
we will make a folder multiple times
comment

<< Task
 
	the aim is to first see if we have arguments given 
	if not then prompt the user

Task

if [[ -z $1 && -z $2 ]]
then       	
	read -p "How Many Directories do you want ? : " numberOfDirectories
	read -p "Whats the directory prefix you would like to have?: " directoryPrefix
else 
	numberOfDirectories=$1;
	directoryPrefix=$2
fi 

for ((i=1; i<=$numberOfDirectories; i++));
do
  mkdir "$directoryPrefix$i"
  chmod 755 $directoryPrefix$i
done

