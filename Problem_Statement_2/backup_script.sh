#!/bin/bash

source="/home/ec2-user/Accuknox/Problem_Statement_1"

echo "Select Backup Option:"
echo "1. Remote Server"
echo "2. AWS S3"

read -p "Enter choice (1 or 2):" choice

case $choice in

1)
	remote_server_user="ec2-user"
	remote_server_ip="54.226.167.116"
	destination="/home/$remote_server_user/backups/"

	echo -e "\e[33mStarting Remote Server Backup...\e[m"
	
	ssh "$remote_server_user@$remote_server_ip" "mkdir -p '$destination'"
	rsync -avz "$source/" "$remote_server_user@$remote_server_ip:$destination/"

	STATUS=$?
	;;

2)
	bucket="s3://my-backup-bucket/Accuknox"

	echo -e "\e[33mStarting AWS S3 Backup...\e[m"
	
	aws s3 sync "$source" "$bucket"

	STATUS=$?
        ;;

*)
	echo "Invalid choice!"
	exit 1
	;;
esac

#-----------------------------------------------------------------------------------------------------------------------------
echo -e "\e[34m--------------------------------\e[0m"
echo "Backup Report"
echo "Date: $(date)"
echo "Source: $source"

if [ "$choice" -eq 1 ]; then
    echo "Destination: Remote Server"
else
    echo "Destination: AWS S3"
fi

if [ "$STATUS" -eq 0 ]; then
    echo -e "Backup Status: \e[32mSUCCESS\e[0m"
else
    echo -e "Backup Status: \e[31mFAILED\e[0m"
fi

echo -e "\e[34m--------------------------------\e[0m"
