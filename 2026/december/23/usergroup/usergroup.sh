#!/usr/bin/env bash

sudo useradd -m tempuser01 
sudo groupadd -t tempgroup
sudo usermod -aG tempgroup tempuser01

if grep 'tempuser01' /etc/passwd; then
	echo "yes" 
else
	echo "no" 
fi

id tempuser01

grep tempuser01 /etc/passwd

sudo grep tempuser01 /etc/shadow

if grep 'tempuser01' /etc/passwd; then
	echo "no" 
else
	echo "yes" 
fi
