#!/usr/bin/env bash

rm -f -v file1 file2 2>/dev/null
touch file1 file2 2>/dev/null

echo "before"
ls -l

chmod 600 file1
chmod 754 file2
chown root:root file1
sudo chown "$USER":"$USER" file2

echo "after"
ls -l

echo "permissions"
echo "file1 should be rw-------"
echo "file2 should be rwxr-xr--"
