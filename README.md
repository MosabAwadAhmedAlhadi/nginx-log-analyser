# 🔍 Nginx Log Analyser

A simple and effective Bash script to analyze Nginx access logs.

This project is part of the [roadmap.sh DevOps projects series](https://roadmap.sh/projects/nginx-log-analyser). It helped me strengthen my skills in shell scripting, log analysis, and working with command-line tools like `awk`, `sort`, and `uniq`.

## 📌 Features

- Automatically downloads a sample Nginx log file or uses a custom URL
- Analyzes the log file to show:
  - Top 5 IP addresses with the most requests
  - Top 5 most requested URLs
  - Top 5 HTTP response codes
  - Top 5 user agents
- Clean, color-free terminal output
- Checks for existing files and asks before re-downloading

---

## 🚀 How to Use

### 📥 1. Clone the Repo

```bash
git clone https://github.com/your-username/nginx-log-analyser.git
cd nginx-log-analyser
```

### ▶️ 2. Run the Script

```bash
chmod +x analyze.sh
./log-analyser.sh
```

### 🌐 Optional: Analyze a Different Log File

```bash
./log-analyser.sh https://your-log-file-url.com/access.log
```

### 📂 Example Output

```yaml
====== Analyze Nginx Logs ======
you provided no url, using defaul url: 
https://gist.githubusercontent.com/kamranahmedse/e66c3b9ea89a1a030d3b739eeeef22d0/raw/77fb3ac837a73c4f0206e78a236d885590b7ae35/nginx-access.log

------ Downloading Nginx Logs ------
Analyzing Logs From: https://gist.githubusercontent.com/kamranahmedse/e66c3b9ea89a1a030d3b739eeeef22d0/raw/77fb3ac837a73c4f0206e78a236d885590b7ae35/nginx-access.log
Log file already exists. Do you want to re-download it? (y/n): n
Using existing file: nginx-access.log
Downloaded log file: nginx-access.log

----- Log Analysis Results -----

----Top 5 IP addresses with the most requests----

178.128.94.113 - 1087 requests
142.93.136.176 - 1087 requests
138.68.248.85 - 1087 requests
159.89.185.30 - 1086 requests
86.134.118.70 - 277 requests

----Top 5 most requested paths----

/v1-health - 4560 requests
/ - 270 requests
/v1-me - 232 requests
/v1-list-workspaces - 127 requests
/v1-list-timezone-teams - 75 requests

----Top 5 response codes----

200 - 5740 responses
404 - 937 responses
304 - 621 responses
400 - 192 responses
"-" - 31 responses

----Top 5 user agents----

DigitalOcean - 4347 requests
Mozilla/5.0 - 513 requests
Mozilla/5.0 - 332 requests
Custom-AsyncHttpClient - 294 requests
Mozilla/5.0 - 282 requests

✅ Analysis complete.
```