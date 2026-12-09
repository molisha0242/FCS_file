#!/bin/bash
# Practical 12: Virtualization - Ubuntu VM on Oracle VirtualBox
# VM name: Ubuntu-Lab, 2 GB RAM, 20 GB VDI disk (dynamically allocated)
# Commands run inside the Ubuntu terminal of the virtual machine:

pwd
ls
mkdir lab
cd lab
echo "Virtualization Lab" > test.txt
cat test.txt
uname -a
free -h
