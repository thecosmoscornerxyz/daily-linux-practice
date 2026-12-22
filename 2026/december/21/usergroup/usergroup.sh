#!/usr/bin/env bash

sudo useradd -m tempuser01 
sudo groupadd -f tempgroup
sudo usermod -aG tempgroup tempuser01

grep tempuser01 /etc/passwd
id tempuser01

grep tempuser01 /etc/passwd
sudo grep tempuser01 /etc/shadow

sudo userdel -r tempuser01
if grep 'tempuser01' /etc/passwd; then
	echo "yes"
else
	echo "no"
fi
