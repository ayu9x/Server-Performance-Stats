# Server Performance Stats

A lightweight Bash script to analyze and display basic server performance statistics. This script is designed to run on any Linux-based server and provides a clear, formatted overview of resource usage.

This project is part of the [roadmap.sh](https://roadmap.sh/projects/server-stats) project series.

## Features

- **Total CPU Usage**: Real-time aggregate CPU consumption.
- **Memory Usage**: Total, Used, and Free memory with percentage calculation.
- **Disk Usage**: Overview of disk space utilization.
- **Top 5 Processes by CPU Usage**: Identified by PID and User.
- **Top 5 Processes by Memory Usage**: Identified by PID and User.
- **Additional Stats**: 
  - OS Version
  - System Uptime
  - Load Average
  - Logged-in Users
  - Failed Login Attempts (Requires log access)

## Prerequisites

- A Linux environment with `bash`.
- Standard utilities: `top`, `ps`, `free`, `df`, `awk`, `grep`.
- (Optional) `sudo` permissions may be required to view failed login attempts from `/var/log/auth.log` or `/var/log/secure`.

## Installation & Usage

1. **Clone the repository**:
   ```bash
   git clone https://github.com/ayu9x/Server-Performance-Stats.git
   cd Server-Performance-Stats
   ```

2. **Make the script executable**:
   ```bash
   chmod +x server-stats.sh
   ```

3. **Run the script**:
   ```bash
   ./server-stats.sh
   ```

### Running with Sudo (Optional)
To see failed login attempts, you may need to run the script with root privileges:
```bash
sudo ./server-stats.sh
```

## Sample Output

```text
================================================================
                 SERVER PERFORMANCE STATISTICS                 
================================================================
Total CPU Usage: 12.5%

Total Memory Usage:
  Used: 2048MB / Total: 8096MB (25.30%)
  Free: 4096MB

Total Disk Usage:
  Used: 15G / Total: 50G (30% usage)

Top 5 Processes by CPU Usage:
  PID     USER      %CPU    COMMAND
  1234    root      5.0     nginx
  ...

... (Additional Stats)
================================================================
```

## License
MIT License
