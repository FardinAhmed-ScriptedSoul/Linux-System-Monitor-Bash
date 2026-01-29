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
    
    
    local usage_percent=$(( (used_mem * 100) / total_mem ))

    if [ "$usage_percent" -ge 80 ]; then
        
        echo -e "Memory: \033[0;31m$((used_mem / 1024))MB / $((total_mem / 1024))MB ($usage_percent%)\033[0m"
        echo -e "\033[0;31m[!] WARNING: HIGH MEMORY USAGE\033[0m"
    else
        echo -e "Memory: \033[0;32m$((used_mem / 1024))MB / $((total_mem / 1024))MB ($usage_percent%)\033[0m"
    fi
}
#search process

# search_process() {
#     if [ ! -z "$1" ]; then
#         echo -e "\n--- Searching for: $1 ---"
#         # Search the 'ps' list for the keyword, excluding the 'grep' command itself
#         ps -eo pid,user,comm | grep -i "$1" | grep -v "grep" | head -n 5
#     fi
# }

#log stats
log_stats() {
    local load=$(cat /proc/loadavg | awk '{print $1}')
    local total_mem=$(grep MemTotal /proc/meminfo | awk '{print $2}')
    local free_mem=$(grep MemFree /proc/meminfo | awk '{print $2}')
    local used_mem=$((total_mem - free_mem))
    local usage_percent=$(( (used_mem * 100) / total_mem ))

    # Format: Timestamp | CPU Load | Mem Usage%
    echo "$(date '+%Y-%m-%d %H:%M:%S') | CPU: $load | MEM: $usage_percent%" >> system_stats.log
}
#List Processes

list_processes() {
    echo -e "\nTop 5 Memory Consuming Processes:"
    echo -e "\nPID\tUSER\tCOMMAND"
    echo -e "---\t----\t-------"
    
    
    ps -ao pid,user,comm --sort=-%mem | head -n 6 | tail -n 5
}
#main loop

tput civis #hide cursor


trap 'tput cnorm; exit' SIGINT
while true; do
    # Clear the screen
    tput cup 0 0
    
    echo "=============================================="
    echo " SYSTEM MONITOR - $(date)"
    echo "=============================================="
    get_cpu_load
    get_memory_usage
    list_processes 
    #search_process "$1"
    log_stats
    echo "=============================================="
    echo "  [Ctrl+C] to Exit  |  Refreshing every 2s"
    
    tput ed
    sleep 2
done


tput cnorm