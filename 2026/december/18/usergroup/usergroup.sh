#!/usr/bin/env bash

sudo useradd -m tempuser01 2>/dev/null
sudo groupadd -f tempgroup 2>/dev/null
sudo usermod -aG tempgroup tempuser01 2>/dev/null

if grep 'tempuser01' /etc/passwd; then
	echo "yes" | bubble
else
	echo "no" | bubble
fi

id groups

grep tempuser01 /etc/passwd 2>/dev/null

sudo grep tempuser01 /etc/shadow 2>/dev/null

grep tempuser01 /etc/passwd 2>/dev/null

sudo userdel -r tempuser01 2>/dev/null

if grep 'tempuser01' /etc/passwd; then
	echo "no" | bubble
else
	echo "yes" | bubble
fi
