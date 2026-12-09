#!/bin/bash
# Practical 1: (a) Linux installation/configuration check
#              (b) GCC compiler - compilation and execution
#              (c) Time stamping and automation using makefile

##### 1(a) Verify the Linux installation #####
lsb_release -a 2>/dev/null || head -4 /etc/os-release
uname -a
hostnamectl 2>/dev/null | head -8
whoami; date

##### 1(b) Introduction to GCC compiler #####
gcc --version
sudo apt update
sudo apt install build-essential
gcc --version

# hello.c
cat > hello.c <<'EOF'
#include<stdio.h>

void main() {

    printf("Hello");

}
EOF

gcc -Wall -c hello.c        # compile to object file hello.o
gcc hello.o -o hello        # link
./hello                     # run
ls -l hello.c hello.o hello

##### 1(c) Time stamping and makefile #####
touch File2.txt
stat File2.txt | tail -5
touch -m -t 202210181920.10 File2.txt      # set modify time manually
stat File2.txt | tail -5

# main.c
cat > main.c <<'EOF'
#include<stdio.h>
#include "calc.h"

void main()
{
    int a,b,c;
    printf("Welcome to main\n");
    a = add(3,4);
    printf("sum is %d",a);
    b = sub(3,2);
    printf("sub is %d",b);
    c = mul(3,2);
    printf("mul is %d",b);
}
EOF

# add.c
cat > add.c <<'EOF'
#include<stdio.h>
#include "calc.h"

int add(int a,int b)
{
    return a+b;
}
EOF

# sub.c
cat > sub.c <<'EOF'
#include<stdio.h>
#include "calc.h"

int sub(int a,int b)
{
    return a-b;
}
EOF

# mul.c
cat > mul.c <<'EOF'
#include<stdio.h>
#include "calc.h"

int mul(int a,int b)
{
    return a*b;
}
EOF

# calc.h
cat > calc.h <<'EOF'
int add(int ,int);
int sub(int,int);
int mul(int,int);
EOF

# makefile (recipe lines must start with a TAB)
printf 'test.exe: main.o add.o sub.o mul.o\n\tgcc -o test.exe main.o add.o sub.o mul.o\n\nmain.o: main.c calc.h\n\tgcc -c main.c\n\nadd.o: add.c calc.h\n\tgcc -c add.c\n\nsub.o: sub.c calc.h\n\tgcc -c sub.c\n\nmul.o: mul.c calc.h\n\tgcc -c mul.c\n\nclean:\n\trm -f *.o *.exe\n' > makefile

cat makefile
make
./test.exe
touch mul.c && make          # only mul.o is rebuilt
make clean
