#!/usr/bin/env bash

ip -brief addr 

ip route

dig + short google.com || nslookup google.com

ss -tulnp | head -n 10

sudo timeout 10 tcpdump -n -i any | head -n 30 

sudo nmap -Pn 127.0.0.1

ip neigh
