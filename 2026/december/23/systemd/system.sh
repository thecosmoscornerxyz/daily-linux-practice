#!/usr/bin/env bash

SERVICE=cups

systemctl status "$SERVICE" -n 10 --no-pager 2>/dev/null

sudo systemctl restart "$SERVICE" 

sudo systemctl enable "$SERVICE" 

journalctl -u "$SERVICE" -n 10 --no-pager

sudo systemctl disable "$SERVICE" 

sudo systemctl stop "$SERVICE" 

systemctl status "$SERVICE" -n 10 --no-pager 2>/dev/null
