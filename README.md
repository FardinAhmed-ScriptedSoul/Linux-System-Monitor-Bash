# Linux System Monitor (Bash)

A lightweight, real-time command-line system monitor built entirely in Bash. This tool interacts directly with the Linux `/proc` virtual filesystem to provide insights into CPU load, memory utilization, and process management.

## Features
* **Real-time Dashboard:** Live updates for CPU load and Memory usage.
* **Kernel Interaction:** Reads raw data from `/proc/loadavg` and `/proc/meminfo`.
* **Smart Warnings:** Visual color-coded alerts (Red) when memory usage exceeds 80%.
* **Process Tracking:** Lists the top 5 memory-consuming processes.
* **Persistence:** Background logging of system stats to `system_stats.log`.
* **Clean UI:** Uses `tput` for a flicker-free, "app-like" experience in the terminal.

## How it Works (OS Concepts)
This project serves as a practical implementation of several Operating System concepts:
* **Process Management:** Utilizing `ps` and signals to monitor the process lifecycle.
* **Virtual Filesystem:** Accessing the `/proc` directory, which acts as the Kernel's interface for system information.
* **Shell Scripting:** Demonstrating the power of Bash for automation and system administration.

