# System Health Monitor Script

A lightweight, automated Bash script designed to monitor core Linux system metrics in real-time. It provides quick visibility into resource utilization, performance bottlenecks, and potential stability issues.

## 📋 Features

The script collects and displays metrics across six key areas:
* **CPU Utilization:** Calculates active CPU usage by subtracting idle percentages.
* **Memory Status:** Displays total, used, and free RAM in Megabytes (MB) alongside usage percentage.
* **Disk Allocation:** Analyzes storage statistics specifically for the root (`/`) partition.
* **Load Average:** Extracts system load over the past 1, 5, and 15 minutes.
* **Process Tracking:** Lists the top 5 resource-heavy processes ranked separately by CPU and Memory.
* **Security Auditing:** Dedicated section to track failed SSH or system login attempts.

## 🛠️ Prerequisites

The script utilizes standard Linux utilities. Ensure your system has the following tools installed (usually built-in):
* `top`
* `awk`
* `free`
* `df`
* `ps`

## 🚀 Getting Started

### 1. Save the Script
Save the script code to a file on your Linux environment, for example, named `health_check.sh`.

### 2. Make it Executable
Before running the script, you must grant it execution permissions:
```bash
chmod +x health_check.sh
```

### 3. Run the Script
Execute the script directly from your terminal:
```bash
./health_check.sh
```

## 📊 Sample Output

```text
==============================
checking system health
==============================
The idle cpu percentage is 94.2
The cpu usage percentage is 5.8

========== MEMORY ==========
Total Memory : 7952 MB
Used Memory  : 2314 MB
Free Memory  : 5638 MB
Usage        : 29.10%

========== DISK ==========
Total Disk : 100G
Used Disk  : 42G
Free Disk  : 58G
Usage      : 42%

========== LOAD AVERAGE ==========
 0.15, 0.08, 0.02

========== TOP 5 PROCESSES BY CPU ==========
  PID USER     COMMAND          %CPU
 1245 root     Xorg              2.1
 3412 user     chrome            1.5
...

========== TOP 5 PROCESSES BY MEMORY ==========
  PID USER     COMMAND          %MEM
 3412 user     chrome            8.4
 1102 root     dockerd           4.1
...

========== FAILED LOGIN ATTEMPTS ==========
```

## 📝 Script Notice & Syntax Fix
Note that line 9 of the current script has a minor syntax typo:
* **Current:** `awk '{print $8'}`
* **Fixed:** `awk '{print $8}'` *(missing closing curly brace inside the quote)*

Ensure this adjustment is made in your local script file for error-free execution.

