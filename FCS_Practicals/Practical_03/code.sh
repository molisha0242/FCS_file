#!/bin/bash
# Practical 3: Directory-oriented commands - cd, pwd, mkdir, rmdir

mkdir ~/dir_lab && cd ~/dir_lab && pwd

# mkdir with -p and -m
mkdir -pm 755 app/build/logs/2026
ls -lR app

# cd
cd app/build && pwd
cd -
cd .. 2>/dev/null; cd ~/dir_lab; pwd

# pwd -L (logical) and pwd -P (physical) with a symbolic link
mkdir -p /tmp/real_dir && ln -s /tmp/real_dir ~/link_dir
cd ~/link_dir && pwd -L && pwd -P
cd ~/dir_lab

# rmdir with -p and -v
mkdir -p grandparent/parent/nested
rmdir -pv grandparent/parent/nested

# cleanup
cd ~ && rm -rf ~/dir_lab ~/link_dir /tmp/real_dir
