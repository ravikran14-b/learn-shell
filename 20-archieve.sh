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

fi


if [ ! -d "$dest_dir" ]; then

 echo " Destination directory: $dest_dir does not exists"

fi

echo "Scanning Files older than $days days in $source_dir"
files_to_delete=$(find "$source_dir" -name "*.log" -type f -mtime +"$days")

if [ -z "$files_to_delete" ]; then 
# -z VARIABLE EMPTY (if no file found older than $days)

echo "No log files found older than $days"
exit 0
#if files not there or there as it is success.. so exiting 0

fi