#!/bin/bash

# Verify user gave source_dir and dest_dir or not
# Check whether dir exists or not
# find the files
# compress the files and place it in dest_dir
# If successfully placed, delete in source_dir
# If error don't delete the file

source_dir=$1
dest_dir=$2
days=${3:-14}

usage(){
    echo "USAGE:: $0 [SOURCE_DIR] [DEST_DIR] [default to 14 days]"
    exit 1

}

# Verify user gave source_dir and dest_dir or not
if [ -z "$source_dir" ] || [ -z "$dest_dir" ]; then
   echo " Source dir and dest dir are missing"
   usage
fi

# Check whether dir exists or not
if [ ! -d "$source_dir" ]; then

    echo "Source dir is empty"
    exit 1

fi

if [ ! -d "$dest_dir" ]; then

    echo "destination dir is empty"
    exit 1

fi

# find the files

echo "processing... finding logs which are modified older than 14 days"

file_to_archieve=$(find $source_dir -name "*.log" -type f -mtime +$days)

if [ -z "$file_to_archieve" ]; then
echo "No log file found older than 14 days"
exit 0
fi

# compress the files and place it in dest_dir

timestamp=$(date +T%-%m-%d-%H-%M-%S)
file_name=$($dest_dir/log-$timestamp.tar.gz)

tar -czf $file_name $file_to_archieve


