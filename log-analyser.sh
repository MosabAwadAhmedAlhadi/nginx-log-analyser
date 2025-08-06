#!/bin/bash

# This script will analyze Nginx log files from a given directory
echo "====== Analyze Nginx Logs ======"

# revice the url as a variable, if not provided, use a default URL
if [ -z "$1" ]; then
   echo -e "you provided no url, using defaul url: \nhttps://gist.githubusercontent.com/kamranahmedse/e66c3b9ea89a1a030d3b739eeeef22d0/raw/77fb3ac837a73c4f0206e78a236d885590b7ae35/nginx-access.log"
   url="https://gist.githubusercontent.com/kamranahmedse/e66c3b9ea89a1a030d3b739eeeef22d0/raw/77fb3ac837a73c4f0206e78a236d885590b7ae35/nginx-access.log"
else
   url="$1"
fi

echo -e "\n------ Downloading Nginx Logs ------"

echo -e "Analyzing Logs From: $url"

# Extract the log file name from the URL
log_file=$(basename "$url")

# Download only if the file doesn't exist or user agrees to re-download
if [ -f "$log_file" ]; then
    read -p "Log file already exists. Do you want to re-download it? (y/n): " choice
    if [[ "$choice" =~ ^[Yy]$ ]]; then
        curl -O "$url"
    else
        echo "Using existing file: $log_file"
    fi
else
    curl -O "$url"
fi

# Confirm file exists after download or reuse
if [ ! -f "$log_file" ]; then
    echo "Failed to download or locate the log file. Exiting."
    exit 1
fi

echo "Downloaded log file: $log_file"
echo -e "\n----- Log Analysis Results -----"

# Perform analysis on the log file
# Function to count top 5 IP addresses
top_ips() {
    echo -e "\n----Top 5 IP addresses with the most requests----\n"
    awk '{print $1}' "$log_file" | sort | uniq -c | sort -nr | head -n 5 | awk '{printf("%s - %s requests\n", $2, $1)}'
}
# Function to count top 5 URLs
top_urls() {
    echo -e "\n----Top 5 most requested paths----\n"
    awk '{print $7}' "$log_file" | sort | uniq -c | sort -nr | head -n 5 | awk '{printf("%s - %s requests\n", $2, $1)}'
}
# Function to count top 5 response codes
top_responses() {
    echo -e "\n----Top 5 response codes----\n"
    awk '{print $9}' "$log_file" | sort | uniq -c | sort -nr | head -n 5 | awk '{printf("%s - %s responses\n", $2, $1)}'
}
# Function to count top 5 user agents
top_user_agents() {
    echo -e "\n----Top 5 user agents----\n"
    awk -F\" '{print $6}' "$log_file" | sort | uniq -c | sort -nr | head -n 5 | awk '{printf("%s - %s requests\n", $2, $1)}'
}
# Call the functions to display the results
top_ips
top_urls
top_responses
top_user_agents

echo -e "\n✅ Analysis complete."