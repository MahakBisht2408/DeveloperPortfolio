#!/usr/bin/env bash
# ==============================================================================
# Script Name : backup.sh
# Description : Validates a target folder, creates a timestamped .tar.gz
#               backup in ~/DeveloperPortfolio_Backups/, prints archive size,
#               and appends an entry to backup.log.
# Usage       : ./backup.sh <folder>
# Author      : Mahak Bisht (Roll No: 2601010222)
# University  : K.R. Mangalam University (School of Engineering and Technology)
# ==============================================================================

set -euo pipefail

# 1. Check that an argument was provided
if [ $# -lt 1 ] || [ -z "${1:-}" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_DIR="${1%/}"
BACKUP_ROOT="${HOME}/DeveloperPortfolio_Backups"
TIMESTAMP="$(date "+%Y-%m-%d_%H-%M-%S")"
LOG_TIMESTAMP="$(date "+%Y-%m-%d %H:%M:%S")"
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_ROOT}/${ARCHIVE_NAME}"
LOG_FILE="${BACKUP_ROOT}/backup.log"

# 2. Check that the provided folder exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source folder '$SOURCE_DIR' does not exist or is not a directory." >&2
    mkdir -p "$BACKUP_ROOT"
    echo "[${LOG_TIMESTAMP}] FAILED: Source folder '$SOURCE_DIR' not found." >> "$LOG_FILE"
    exit 1
fi

# 3. Create backup directory if missing
mkdir -p "$BACKUP_ROOT"

# 4. Create compressed archive
PARENT_DIR="$(cd "$(dirname "$SOURCE_DIR")" && pwd)"
TARGET_NAME="$(basename "$SOURCE_DIR")"

tar -czf "$ARCHIVE_PATH" -C "$PARENT_DIR" "$TARGET_NAME"

# 5. Compute archive size and report success
ARCHIVE_SIZE="$(du -h "$ARCHIVE_PATH" | awk '{print $1}')"

echo "Backup created successfully!"
echo "  Source  : ${PARENT_DIR}/${TARGET_NAME}"
echo "  Archive : ${ARCHIVE_PATH}"
echo "  Size    : ${ARCHIVE_SIZE}"

# 6. Append log line to backup.log
echo "[${LOG_TIMESTAMP}] SUCCESS: Created ${ARCHIVE_NAME} (${ARCHIVE_SIZE}) from ${PARENT_DIR}/${TARGET_NAME}" >> "$LOG_FILE"
echo "  Log     : ${LOG_FILE}"
