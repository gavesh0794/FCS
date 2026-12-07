#!/bin/bash
# Practical 5: POSIX Process Management (fork, exec, wait)

gcc -Wall fork_demo.c -o fork_demo
./fork_demo

gcc -Wall exec_demo.c -o exec_demo
./exec_demo

gcc -Wall wait_demo.c -o wait_demo
./wait_demo
