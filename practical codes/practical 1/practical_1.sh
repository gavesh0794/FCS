#!/bin/bash
# Practical 1: GCC Setup, Compilation Stages, Time Stamping, and Makefile Automation

# A. Check / Install GCC
gcc --version
sudo apt update
sudo apt install build-essential
gcc --version

# B. Write hello.c and Run 4-Stage GCC Compilation
cat << 'EOF' > hello.c
#include <stdio.h>

int main() {
    printf("Hello World!\n");
    return 0;
}
EOF

gcc -E hello.c -o hello.i
gcc -S hello.i -o hello.s
gcc -c hello.s -o hello.o
gcc hello.o -o hello
file hello.o hello
./hello

# C. Time Stamping of Files
mkdir -p ~/ts_lab && cd ~/ts_lab
echo "hello gavesh" > notes.txt
ls -lu notes.txt
ls -lc notes.txt
touch -a -t 202601151030.00 notes.txt
touch -m -t 202602201445.00 notes.txt
stat notes.txt

# D. Automating Multi-File Build Using Makefile
cat << 'EOF' > calc.h
int add(int, int);
int sub(int, int);
int mul(int, int);
EOF

cat << 'EOF' > main.c
#include <stdio.h>
#include "calc.h"

int main() {
    int a, b, c;
    printf("Welcome to main\n");
    a = add(3, 4);
    printf("sum is %d\n", a);
    b = sub(3, 2);
    printf("sub is %d\n", b);
    c = mul(3, 2);
    printf("mul is %d\n", c);
    return 0;
}
EOF

cat << 'EOF' > add.c
#include "calc.h"

int add(int a, int b) {
    return a + b;
}
EOF

cat << 'EOF' > sub.c
#include "calc.h"

int sub(int a, int b) {
    return a - b;
}
EOF

cat << 'EOF' > mul.c
#include "calc.h"

int mul(int a, int b) {
    return a * b;
}
EOF

cat << 'EOF' > Makefile
test.exe: main.o add.o sub.o mul.o
	gcc -o test.exe main.o add.o sub.o mul.o

main.o: main.c calc.h
	gcc -c main.c

add.o: add.c calc.h
	gcc -c add.c

sub.o: sub.c calc.h
	gcc -c sub.c

mul.o: mul.c calc.h
	gcc -c mul.c

clean:
	rm -f *.o *.exe
EOF

make
./test.exe
make clean
