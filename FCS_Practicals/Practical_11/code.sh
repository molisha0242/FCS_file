#!/bin/bash
# Practical 11: Cloud-based virtual machine (Ubuntu on Google Cloud Compute Engine)
# VM name: cloud-lab-vm  (Compute Engine -> VM Instances -> Create Instance -> SSH)

pwd
ls
mkdir cloudlab
cd cloudlab
echo "Cloud Computing Lab" > test.txt
cat test.txt
whoami
free -h
df -h
uname -a
