#!/bin/bash
# Practical 13: System performance monitoring

top                          # press 'q' to exit

sudo apt update
sudo apt install htop
htop                         # press F10 to exit

vmstat
vmstat 2                     # press Ctrl + C to stop

sudo apt install sysstat
iostat
iostat 2                     # press Ctrl + C to stop

free -h
