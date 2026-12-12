#!/bin/bash

#instead of deleting the files directly... we archieve the files in another server and delete from there
source_dir=$1   
dest_dir=$2
days=${3:-14}

usage(){
    echo "USAGE:: $0 [SOURCE_DIR] [days(Optional, default to 14 days)]"
    exit 1
}

if [ -z "$source_dir" ] || [ -z "$dest_dir" ]; then

# -z is to check variable empty or not (arg passed or not) if empty then its true
# || it means or. If any one expression is true overall will be true
# So we should use &&. If any one is true and one is false. Overall is false

    echo "Either source or destination directory are missing"
    usage

fi

if [ ! -d "$source_dir" ]; then

 echo " Source directory: $source_dir does not exists"
 exit 1
fi


if [ ! -d "$dest_dir" ]; then

 echo " Destination directory: $dest_dir does not exists"
 exit 1

fi

echo "Scanning files older than $days days in $source_dir"
files_to_archieve=$(find $source_dir -name "*.log" -type f -mtime +$days)

if [ -z "$files_to_archieve" ]; then 
# -z VARIABLE EMPTY (if no file found older than $days)

    echo "No log files found older than $days"
    exit 0
# if files not there or there as it is success.. so exiting 0

fi

# timestamp=$(date +%Y-%m-%d-%H-%M-%S)

# file_name="$dest_dir/log-$timestamp.tar.gz"

# tar -czf "$file_name" $files_to_archieve

# if [ $? -ne 0 ]; then

#     echo "Logs archieved is failed"
#     exit 1

# else

#     echo "Logs are archieved : $file_name"

# while IFS= read -r line
# do 

#     echo "File is going to be deleted: $line"
#     rm -f $line
#     echo "File deleted: $line"

# done <<< "$files_to_archieve"

# fi

# # < - for files input
# # <<< - variable as input