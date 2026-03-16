# Cloud Fault Tolerance System ☁️🛡️

A simulated, automated fault-tolerance architecture built with **AWS principles**, **Docker containerization**, and **Linux shell scripting**. This project demonstrates the ability to monitor, diagnose, and automatically remediate failing microservices in a cloud-native or hybrid environment.

## 🚀 Overview

This repository provides a lightweight demonstration of high availability and self-healing infrastructure. The setup consists of:
1.  **A simulated application (`app.py`)** running inside a Docker container.
2.  **A master monitoring script (`monitor.sh`)** acting as a health-check daemon using native Linux commands.

The daemon constantly watches the container's health via the Docker daemon socket (simulating a Kubernetes liveness probe or AWS Auto Scaling Group health check). When a failure is detected, it automatically orchestrates a restart and logs the anomaly. 

## 🛠️ Technologies Used
-   **Linux Command Line (Bash):** For system-level process monitoring, log parsing, and automation.
-   **Docker:** For containerizing the application workload, ensuring environment consistency.
-   **Python:** The backend application simulator. 
-   **Concepts demonstrated:** CI/CD pipeline principles, self-healing infrastructure, Log Aggregation, process scheduling.

*(Note: In a full AWS deployment, the `monitor.sh` script logic would be handled by a combination of AWS CloudWatch Alarms triggering AWS Lambda functions, SNS notifications, or ECS/EKS control planes. This script simulates that underlying health-check engine locally.)*

## ⚙️ How it works

1.  **Containerization:** The `app.py` script is packaged into an isolated environment using the `Dockerfile`.
2.  **Continuous Monitoring:** The `monitor.sh` script runs continuously in the background on the host system. It uses `docker ps` to query the Docker engine for the specific container. 
3.  **Automated Remediation:** If the container drops offline (crashes, memory limit exceeded, manual kill), the watcher script detects the absence of the process.
4.  **Recovery & Logging:** The script immediately triggers `docker start` to spin the service back up, minimizing downtime. All events (successes, failures, restarts) are appended to a simulated system log (`/var/log/container_monitor.log`) for later auditing and Datadog/Splunk ingestion.

## 💻 Running the Demo

### Prerequisites
- Bash (Linux/macOS terminal)
- Docker Desktop / Docker Engine installed and running

### Setup

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/mogilivishal/cloud-fault-tolerance-system.git
    cd cloud-fault-tolerance-system
    ```

2.  **Build the Docker image:**
    ```bash
    docker build -t app_container_image .
    ```

3.  **Run the container initially:**
    ```bash
    docker run -d --name app_container app_container_image
    ```

4.  **Start the monitoring daemon:**
    ```bash
    # You might need sudo depending on your Docker permissions
    ./monitor.sh
    ```

### Simulating a Failure
Open a new terminal window and kill the container to simulate a crash:
```bash
docker stop app_container
```
Watch the output of the `monitor.sh` terminal window. You will see it detect the failure and immediately restart the container!

## 📈 Future Enhancements
- [ ] Integrate **AWS CLI** within the script to push Custom Metrics to CloudWatch.
- [ ] Add an AWS SNS notification trigger upon container restart.
- [ ] Migrate the raw Docker commands to a `docker-compose.yml` with native `restart: always` policies, or a Kubernetes Deployment manifest (`deployment.yaml`).
