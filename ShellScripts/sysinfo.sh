#!/usr/bin/env bash
# ==============================================================================
# Script Name : sysinfo.sh
# Description : Prints a formatted System Information Report (CPU, Memory, Top 3
#               CPU Processes) across macOS and Linux environments.
# Author      : Mahak Bisht (Roll No: 2601010222)
# University  : K.R. Mangalam University (School of Engineering and Technology)
# ==============================================================================

set -euo pipefail

CURRENT_DATE="$(date "+%Y-%m-%d %H:%M:%S %Z")"
OS_TYPE="$(uname -s)"

echo "========================================================================"
echo "SYSTEM INFORMATION REPORT | Mahak Bisht | Roll No: 2601010222 | ${CURRENT_DATE}"
echo "========================================================================"
echo ""

# --- CPU Model & Core Count ---
echo "[1] CPU Information"
if [[ "$OS_TYPE" == "Darwin" ]]; then
    CPU_MODEL="$(sysctl -n machdep.cpu.brand_string 2>/dev/null || echo "Unknown Apple Silicon")"
    CPU_CORES="$(sysctl -n hw.ncpu 2>/dev/null || echo "Unknown")"
else
    if command -v lscpu >/dev/null 2>&1; then
        CPU_MODEL="$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
        CPU_CORES="$(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
    else
        CPU_MODEL="$(awk -F: '/model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo)"
        CPU_CORES="$(nproc 2>/dev/null || grep -c ^processor /proc/cpuinfo)"
    fi
fi
echo "  CPU Model : ${CPU_MODEL}"
echo "  CPU Cores : ${CPU_CORES}"
echo ""

# --- Total & Used Memory ---
echo "[2] Memory Usage"
if [[ "$OS_TYPE" == "Darwin" ]]; then
    TOTAL_BYTES="$(sysctl -n hw.memsize)"
    PAGE_SIZE="$(pagesize)"
    vm_stat | awk -v total_bytes="$TOTAL_BYTES" -v page_size="$PAGE_SIZE" '
        /Pages active:/     { gsub(/\./, "", $3); active = $3 }
        /Pages wired down:/ { gsub(/\./, "", $4); wired = $4 }
        /Pages occupied by compressor:/ { gsub(/\./, "", $5); comp = $5 }
        END {
            total_gb = total_bytes / (1024 * 1024 * 1024);
            used_bytes = (active + wired + comp) * page_size;
            used_gb = used_bytes / (1024 * 1024 * 1024);
            avail_gb = total_gb - used_gb;
            printf "  Total RAM : %.2f GiB\n", total_gb;
            printf "  Used RAM  : %.2f GiB (active + wired + compressed)\n", used_gb;
            printf "  Free/Reclaimable : %.2f GiB\n", avail_gb;
        }
    '
else
    free -h | awk '/^Mem:/ {
        printf "  Total RAM : %s\n", $2;
        printf "  Used RAM  : %s\n", $3;
        printf "  Available : %s\n", $7;
    }'
fi
echo ""

# --- Top 3 Processes by CPU Usage ---
echo "[3] Top 3 Processes by CPU Usage"
printf "  %-8s %-7s %-7s %s\n" "PID" "%CPU" "%MEM" "COMMAND"
ps -axo pid=,pcpu=,pmem=,comm= | sort -k2 -nr | head -n 3 | awk '{
    pid=$1; cpu=$2; mem=$3;
    cmd="";
    for (i=4; i<=NF; i++) cmd = (cmd == "" ? $i : cmd " " $i);
    printf "  %-8s %-7s %-7s %s\n", pid, cpu, mem, cmd
}'
echo ""

echo "========================================================================"
echo "Report generated successfully."
echo "========================================================================"
