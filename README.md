# Server Performance Stats

A lightweight Bash script that analyzes and displays essential Linux server performance statistics in a clean, readable terminal dashboard.

This project was built to strengthen Linux system administration and shell scripting skills by leveraging native Linux utilities and text-processing tools.

---

## Features

* CPU usage monitoring
* Memory usage statistics

  * Total memory
  * Used memory
  * Available memory
  * Usage percentage
* Disk usage statistics

  * Total disk space
  * Used space
  * Available space
  * Usage percentage
* Top 5 processes by CPU usage
* Top 5 processes by memory usage
* Operating system information
* System uptime
* Load average
* Logged-in users
* Colored and formatted terminal output
* Dependency validation before execution

---

## Technologies Used

* Bash
* Linux
* `top`
* `free`
* `df`
* `ps`
* `awk`
* `grep`
* `cut`
* `tr`
* `hostname`
* `uptime`
* `who`

---

## Project Structure

```text
server-performance-stats/
│
├── server-stats.sh
├── README.md
├── LICENSE
├── .gitignore
└── screenshots/
    └── output.png
```

---

## Requirements

* Linux operating system
* Bash
* Standard GNU/Linux utilities:

  * top
  * free
  * df
  * ps
  * awk
  * grep
  * hostname
  * uptime
  * who

---

## Installation

Clone the repository:

```bash
git clone git@github.com:Samuelmasih6/server-performance-stats.git
```

Navigate to the project:

```bash
cd server-performance-stats
```

Make the script executable:

```bash
chmod +x server-stats.sh
```

Run the script:

```bash
./server-stats.sh
```

---

## Sample Output

```text
===========================================================
               SERVER PERFORMANCE STATS
===========================================================

System Information
-------------------------------------------------------
Generated At:        23-07-2026 01:45:20 PM
Hostname:            localhost.localdomain

Operating System
-------------------------------------------------------
OS:                  Rocky Linux 9.6 (Blue Onyx)

System Uptime
-------------------------------------------------------
Uptime:              up 3 hours, 18 minutes

Load Average
-------------------------------------------------------
1, 5, 15 min:        0.11, 0.09, 0.07

Logged-in Users
-------------------------------------------------------
Current Users:       1

CPU Usage
-------------------------------------------------------
Total CPU Usage:     13.50%

Memory Usage
-------------------------------------------------------
Total Memory:        9598 MB
Used Memory:         3720 MB
Available Memory:    5878 MB
Usage Percentage:    38.76%

Disk Usage
-------------------------------------------------------
Total Disk:          30G
Used Space:          20G
Available Space:     9.3G
Usage Percentage:    69%

Top 5 Processes by CPU Usage
-------------------------------------------------------
PID      COMMAND                  %CPU
5421     zed                      18.2
6130     chrome                    7.8
...

Top 5 Processes by Memory Usage
-------------------------------------------------------
PID      COMMAND                  %MEM
6130     chrome                    5.3
5421     zed                       3.4
...
```

---

## Learning Outcomes

This project helped reinforce practical Linux and Bash scripting concepts, including:

* Writing modular Bash scripts using functions
* Working with shell variables and local scope
* Command substitution
* Text processing with `awk`, `grep`, `cut`, and `tr`
* Parsing Linux system information
* Monitoring CPU, memory, and disk usage
* Working with Linux processes using `ps`
* Formatting terminal output using `printf`
* Dependency checking in shell scripts
* Organizing maintainable shell projects

---

## Commands Used

| Command    | Purpose                        |
| ---------- | ------------------------------ |
| `top`      | CPU utilization                |
| `free`     | Memory information             |
| `df`       | Disk usage                     |
| `ps`       | Process information            |
| `uptime`   | System uptime and load average |
| `hostname` | Host information               |
| `who`      | Logged-in users                |
| `awk`      | Text parsing and calculations  |
| `grep`     | Pattern matching               |
| `cut`      | Field extraction               |
| `tr`       | Character translation          |

---

## Future Improvements

* Network usage statistics
* Disk I/O monitoring
* Swap usage
* Running services summary
* Failed login attempts
* Export report to a file
* JSON output support
* Email alerts for high resource usage
* Interactive dashboard using `dialog` or `whiptail`

---

## License

This project is licensed under the MIT License.

---

## Acknowledgements

This project was inspired by the **[Server Performance Stats](https://roadmap.sh/projects/server-stats)** project from the DevOps roadmap and was built as a hands-on exercise to develop Linux administration and shell scripting skills.

---

## Author

**Samuel Masih**

GitHub: https://github.com/Samuelmasih6

