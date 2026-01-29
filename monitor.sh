#!/bin/bash

#cpu load

get_cpu_load(){
    local load=$(cat /proc/loadavg | awk '{print $1}')
    echo "CPU Load(1min): $load"
}

#get momorey usage
get_memory_usage(){
    local total_mem=$(grep MemTotal /proc/meminfo | awk '{print $2}')
    local free_mem=$(grep MemFree /proc/meminfo | awk '{print $2}')
    local used_mem=$((total_mem - free_mem))
    echo "Memory: $((used_mem / 1024))MB / $((total_mem / 1024))MB"
}

#main loop
clear

while true;do
    echo "================ System Monitor ================"
    echo "SYSTEM TIME: $(date)"
    echo "==============================================="
    get_cpu_load
    get_memory_usage
    echo "==============================================="
    sleep 2
    clear
done
