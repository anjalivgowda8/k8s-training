# Kubernetes Training Project 🚀

A complete beginner-friendly Kubernetes + Shell Scripting training project for practicing:

- Kubernetes basics
- Deployments
- Services
- Pods
- Scaling
- Logging
- MySQL inside Kubernetes
- CRUD operations
- Shell scripting automation
- Menu-driven DevOps utilities

---

# 📁 Project Structure

```bash
k8s-training/
│
├── k8s-menu.sh
├── nginx.yaml
├── mysql.yaml
├── test-client.yaml
└── README.md
```

---

# 📌 Project Overview

This project provides:

✅ Menu-driven Kubernetes management using Bash Shell Script  
✅ NGINX deployment on Kubernetes  
✅ MySQL deployment on Kubernetes  
✅ CRUD operations inside MySQL  
✅ Pod management utilities  
✅ Kubernetes troubleshooting commands  
✅ DevOps beginner practice environment

---

# 🛠 Prerequisites

Before starting, install the following:

## 1. Install Docker

### Ubuntu

```bash
sudo apt update
sudo apt install docker.io -y
```

### Verify

```bash
docker --version
```

---

## 2. Install Kubernetes CLI (kubectl)

### Ubuntu

```bash
curl -LO "https://dl.k8s.io/release/$(curl -L -s \
https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
```

```bash
chmod +x kubectl
sudo mv kubectl /usr/local/bin/
```

### Verify

```bash
kubectl version --client
```

---

## 3. Install Minikube

### Ubuntu

```bash
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64
```

```bash
sudo install minikube-linux-amd64 /usr/local/bin/minikube
```

### Verify

```bash
minikube version
```

---

# 🚀 Start Kubernetes Cluster

## Start Minikube

```bash
minikube start
```

## Verify Cluster

```bash
kubectl get nodes
```

Expected output:

```bash
NAME       STATUS   ROLES           AGE   VERSION
minikube   Ready    control-plane   1m    v1.xx.x
```

---

# 📜 Kubernetes Architecture Overview

## Kubernetes Components

| Component | Purpose |
|---|---|
| Pod | Smallest deployable unit |
| Deployment | Manages pods |
| Service | Exposes applications |
| Namespace | Logical isolation |
| Node | Worker machine |
| Cluster | Collection of nodes |

---

# 🐚 Shell Script Automation

The project includes a menu-driven Bash script:

```bash
k8s-menu.sh
```

This script automates Kubernetes tasks such as:

- Creating namespaces
- Deploying applications
- Viewing logs
- Scaling deployments
- Restarting deployments
- MySQL CRUD operations
- Opening pod shells

---

# ⚙️ Give Execute Permission

```bash
chmod +x k8s-menu.sh
```

---

# ▶️ Run the Script

```bash
./k8s-menu.sh
```

---

# 📋 Menu Features

| Option | Description |
|---|---|
| 1 | Create Namespace |
| 2 | Deploy NGINX |
| 3 | Deploy MySQL |
| 4 | View All Resources |
| 5 | View Pods |
| 6 | View Services |
| 7 | Describe Pod |
| 8 | View Logs |
| 9 | Scale Deployment |
| 10 | Delete Deployment |
| 11 | Open Pod Shell |
| 12 | Launch Test Client |
| 13 | MySQL CRUD Test |
| 14 | Delete Namespace |
| 15 | Cluster Info |
| 16 | Node Info |
| 17 | Top Pods |
| 18 | Restart Deployment |
| 19 | Port Forward |
| 20 | Exit |

---

# 🌐 NGINX Deployment

## Deploy NGINX

```bash
kubectl apply -f nginx.yaml
```

---

## Verify Deployment

```bash
kubectl get all -n training-ns
```

---

## Access NGINX

### Minikube

```bash
minikube service nginx-service -n training-ns
```

### Docker Desktop / Bare Metal

```bash
http://localhost:30007
```

or

```bash
http://NODE-IP:30007
```

---

# 🛢 MySQL Deployment

## Deploy MySQL

```bash
kubectl apply -f mysql.yaml
```

---

## Verify MySQL Pod

```bash
kubectl get pods -n training-ns
```

---

# 🧪 Test Client Pod

A MySQL client pod is used to connect internally to the MySQL service.

## Deploy Client Pod

```bash
kubectl apply -f test-client.yaml
```

---

## Open Client Shell

```bash
kubectl exec -it mysql-client -n training-ns -- bash
```

---

# 🔗 Connect to MySQL

Inside the container:

```bash
mysql -h mysql-service -uroot -proot123
```

---

# 🧾 MySQL CRUD Operations

---

## Create Database

```sql
CREATE DATABASE trainingdb;
```

---

## Use Database

```sql
USE trainingdb;
```

---

## Create Table

```sql
CREATE TABLE students(
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    marks INT
);
```

---

## Insert Data

```sql
INSERT INTO students(name,marks)
VALUES
('Sanjeev',90),
('Rahul',85);
```

---

## Read Data

```sql
SELECT * FROM students;
```

---

## Update Data

```sql
UPDATE students
SET marks=95
WHERE name='Sanjeev';
```

---

## Delete Data

```sql
DELETE FROM students
WHERE name='Rahul';
```

---

# ☸️ Useful Kubernetes Commands

---

## Get All Resources

```bash
kubectl get all -n training-ns
```

---

## Get Pods

```bash
kubectl get pods -n training-ns
```

---

## Describe Pod

```bash
kubectl describe pod POD_NAME -n training-ns
```

---

## View Logs

```bash
kubectl logs POD_NAME -n training-ns
```

---

## Open Pod Shell

```bash
kubectl exec -it POD_NAME -n training-ns -- bash
```

---

## Scale Deployment

```bash
kubectl scale deployment nginx-deploy --replicas=5 -n training-ns
```

---

## Restart Deployment

```bash
kubectl rollout restart deployment nginx-deploy -n training-ns
```

---

## Delete Deployment

```bash
kubectl delete deployment nginx-deploy -n training-ns
```

---

## Delete Namespace

```bash
kubectl delete namespace training-ns
```

---

# 📖 Kubernetes YAML Explanation

---

## Deployment

A Deployment manages pod replicas.

Example:

```yaml
kind: Deployment
```

---

## Service

A Service exposes applications internally or externally.

Example:

```yaml
kind: Service
```

---

## Namespace

Namespaces isolate environments.

Example:

```yaml
kind: Namespace
```

---

# 📚 Shell Scripting Concepts Used

| Concept | Example |
|---|---|
| Variables | `NAMESPACE="training-ns"` |
| Loops | `while true` |
| Conditions | `case` |
| User Input | `read -p` |
| Command Execution | `kubectl get pods` |

---

# 🛠 Troubleshooting

## Pod Not Starting

Check logs:

```bash
kubectl logs POD_NAME -n training-ns
```

---

## Image Pull Error

Verify internet connection:

```bash
docker pull nginx
```

---

## Service Not Accessible

Verify NodePort:

```bash
kubectl get svc -n training-ns
```

---

## Namespace Missing

Create namespace:

```bash
kubectl create namespace training-ns
```

---

# 📈 Learning Outcomes

After completing this project, you will understand:

✅ Kubernetes architecture  
✅ Pods and Deployments  
✅ Services and Networking  
✅ Namespace management  
✅ Scaling applications  
✅ Logs and debugging  
✅ MySQL deployment on Kubernetes  
✅ Bash shell scripting  
✅ DevOps automation basics

---

# 🎯 Recommended Next Topics

After this project, learn:

- Helm Charts
- Kubernetes Ingress
- Persistent Volumes
- ConfigMaps & Secrets
- CI/CD with Jenkins
- Docker Compose
- Terraform
- AWS EKS
- Monitoring with Prometheus & Grafana

---

# 👨‍💻 Author

Kubernetes & DevOps Training Project

Built for learning:
- Kubernetes
- Shell Scripting
- DevOps Automation
- Cloud Native Technologies

---

# ⭐ Contribute

Feel free to improve this project by adding:

- Persistent storage
- Monitoring stack
- Ingress controller
- Helm support
- CI/CD pipelines

---

# 📜 License

This project is open-source and free to use for learning purposes.