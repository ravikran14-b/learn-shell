#!/bin/bash

source_dir=$1
days=${2:-14} 
# Running ./cleanup.sh /var/log 30 sets days to 30.   
# Running ./cleanup.sh /var/log (omitting the 2nd argument) sets days to 14.

usage(){
    echo "USAGE:: $0 [SOURCE_DIR] [days(Optional, default to 14 days)]"
    exit 1
}

if [ -z "$source_dir" ]; then
    echo "ERROR:: Missing parameters"
    usage
fi

if [ ! -d "$source_dir" ]; then 
# -d shows if there is an empty dir or not
# ! states false statement
# if we write only -d out put will be empty

    echo "ERROR:: $source_dir does not exists"
    exit 1
 fi

echo "Scanning Files older than $days in $source_dir"
files_to_delete=$(find "$source_dir" -name "*.log" -type f -mtime +"$days")

if [ -z "$files_to_delete" ]; then 
# -z if files are empty

echo "No log files found older than $days"
exit 0
#if files not there as it is success.. so exiting 0

fi

while IFS= read -r line
do 

echo "File is going to be deleted: $line"
remove -f $line
echo "File deleted: $line"

done <<< "$files_to_delete"

# < - for files input
# <<< - variable as input
