#!/bin/bash

log_file=$1
max_size_mb=${2:-10}    # Default size limit: 10 MB
keep_days=${3:-7}       # Delete old backups after 7 days


# 1. Check if log file path is given
if [ -z "$log_file" ]; then
    echo "USAGE:: $0 <LOG_FILE> [MAX_SIZE_MB] [KEEP_DAYS]"
    exit 1
fi

# 2. Check if the log file exists
if [ ! -f "$log_file" ]; then
    echo "ERROR:: $log_file does not exist"
    exit 1
fi

# 3. Get current file size in MB
file_size=$(du -m "$log_file" | awk '{print $1}')

# 4. Skip if file is smaller than the limit
if [ "$file_size" -lt "$max_size_mb" ]; then
    echo "File is ${file_size}MB (limit is ${max_size_mb}MB). No rotation needed."
    exit 0
fi

# 5. Copy with timestamp, clear original file, and zip the copy
timestamp=$(date +%Y-%m-%d-%H-%M-%S)
backup_file="${log_file}-${timestamp}"

cp "$log_file" "$backup_file"
truncate -s 0 "$log_file"
gzip "$backup_file"

echo "Rotated: ${backup_file}.gz"

# 6. Delete old zipped backups older than $keep_days days
find "$(dirname "$log_file")" -name "$(basename "$log_file")-*.gz" -type f -mtime +"$keep_days" -delete
echo "Cleaned up backups older than $keep_days days."