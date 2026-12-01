#!/bin/bash


user_id=$(id -u)
logs_folder="/var/log/shell-practice"
logs_file="${logs_folder}/$0.log"


if [ $user_id -ne 0 ]; then
     echo "Please run the script with sudo accesss"
     exit 1
fi

mkdir -p $logs_folder

echo "script started executing at $(date +"%F %T")"

validate(){
    if [ $1 -ne 0 ]; then
       echo "$2....FAILED" | tee -a $logs_file # Saves (appends) it into $logs_file so you have a permanent record for debugging later.
       exit 1
else 
   echo "$2... SUCCESS" | tee -a $logs_file # Prints it on your terminal screen so you can watch what is happening live.
fi
}

echo "proceeding"
dnf install nginx -y &>> $logs_file #it wont print on screen... directly saves into the logfile
validate $? "Nginx Installation"

dnf install mysql -y
validate $? "mysql installation"

echo "script execution completed at $(date +"%F %T")" &>> $logs_file
