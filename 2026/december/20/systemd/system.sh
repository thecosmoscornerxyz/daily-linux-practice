#!/usr/bin/env bash

SERVICE=cups

systemctl status "$SERVICE" -n 10 --no-pager 2>/dev/null

sudo systemctl restart "$SERVICE" 2>/dev/null

sudo systemctl enable "$SERVICE" 2>/dev/null

journalctl -u "$SERVICE" -n 10 --no-pager 2>/dev/null

sudo systemctl disable "$SERVICE" 2>/dev/null

sudo systemctl stop "$SERVICE" 2>/dev/null

systemctl status "$SERVICE" -n 10 --no-pager 2>/dev/null
