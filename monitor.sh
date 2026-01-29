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

#List Processes

list_processes() {
    echo -e "\nTop 5 Memory Consuming Processes:"
    echo -e "\nPID\tUSER\tCOMMAND"
    echo -e "---\t----\t-------"
    
    ps -eo pid,user,comm --sort=-%mem | head -n 6 | tail -n 5
}
#main loop

tput civis #hide cursor

while true; do
    # Clear the screen
    tput cup 0 0
    
    echo "=============================================="
    echo " SYSTEM MONITOR - $(date)"
    echo "=============================================="
    get_cpu_usage
    get_mem_usage
    list_processes
    echo "=============================================="
    echo "  [Ctrl+C] to Exit  |  Refreshing every 2s"
    
    
    tput ed
    
    sleep 2
done


tput cnorm