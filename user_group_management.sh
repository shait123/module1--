#!/bin/bash
# write a script that reads a CSV file of new employees and creates 
# their users, groups, and generates temperorary passwords automatically
CSV_FILE="employees.csv"
LOG_FILE="/var/log/user_creation.log"

# Check if script is run as root
if [ "$EUID" -ne 0 ]; then
  echo "Run this script as root"
  exit 1--->why it is important to run this script as root only  
fi

# Skip header and read CSV
tail -n +2 "$CSV_FILE" | while IFS=',' read -r username group
do
    # Check and create group
    if ! getent group "$group" > /dev/null; then
        groupadd "$group"
        echo "Group $group created" >> "$LOG_FILE"
    fi

    # Check and create user
    if ! id "$username" &>/dev/null; then
        # Generate temporary password
        temp_pass=$(openssl rand -base64 12)

        useradd -m -g "$group" "$username"
        echo "$username:$temp_pass" | chpasswd

        # Force password change on first login
        chage -d 0 "$username"

        echo "User: $username | Temp Password: $temp_pass" >> "$LOG_FILE"
        echo "User $username created"
    else
        echo "User $username already exists" >> "$LOG_FILE"
    fi
done
