#!/bin/bash

echo "Enter User Name:"

read username

echo "Enter User Role:"

read userrole

echo "Enter User Permission Level:"

read userpermissions

read -p "Enter User Contract Duration: " usercontractduration

sudo useradd -m $username

echo "The user name $username with the role $userrole and permission Level $userpermissions with contract duration of $usercontractduration  has been created on $(date)"




