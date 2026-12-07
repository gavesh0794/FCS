#!/bin/bash
# Practical 6: Linux Memory Management (free, vmstat, sbrk, malloc, demand paging)

# 1. System Memory Telemetry
free -h
vmstat 1 3

# 2. Tracing Heap Expansion with sbrk()
gcc -Wall sbrk_demo.c -o sbrk_demo
./sbrk_demo

# 3. Observing malloc() Thresholds (Heap vs mmap)
gcc -Wall malloc_threshold.c -o malloc_threshold
./malloc_threshold

# 4. Observing Demand Paging & Inspecting Live Memory Maps
gcc -Wall demand_paging.c -o demand_paging
./demand_paging

# Run in a second terminal while demand_paging is paused at getchar():
# Replace <PID> with the printed Process PID
# head -n 5 /proc/<PID>/maps
# pmap -x <PID> | tail -n 3
