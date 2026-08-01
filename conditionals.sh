#!/bin/bash


read -p "Enter the Course Name: " course


if [[ $course == "Maths" ]]; 
then
	echo "This is not the valid Portal"
else 
	read -p "Enter the Marks: " marks
	echo "The course entered is $course and the marks entered are $marks"
fi


