#!/bin/bash

source_dir=$1
days=${2:-14} 
# Running ./cleanup.sh /var/log 30 sets days to 30.   
# Running ./cleanup.sh /var/log (omitting the 2nd argument) sets days to 14.

usage(){
    echo -0 "USAGE:: $0 [SOURCE_DIR] [days(Optional, default to 14 days)]"
    exit 1
}

if [ -z "$source_dir" ]; then
    echo "ERROR:: Missing parameters"
    usage
fi

if [ ! -d "$source_dir" ]; then 

    echo -e "ERROR:: $source_dir does not exists"
 
 fi