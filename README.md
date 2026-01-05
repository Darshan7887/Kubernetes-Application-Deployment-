🚀 Kubernetes Application Deployment – Assignment 2

📌 Overview
Production-style deployment of a Dockerized Python application on Kubernetes (Minikube). The project focuses on containerization, configuration management, health checks, rolling updates, and service exposure using Kubernetes best practices.

🏗️ Architecture
User → NodePort Service → Kubernetes Deployment (2 replicas) → Pods → Flask App

📂 Structure
app/        → Python application with /health endpoint
docker/     → Production Dockerfile
k8s/        → Deployment, Service, ConfigMap, Secret
demo.sh     → One-command demo

🐳 Docker
- Base image: python:3.11-slim
- Lightweight and secure
- No secrets baked into the image
- Image built locally and loaded into Minikube

☸️ Kubernetes Deployment
- API: apps/v1
- Replicas: 2
- Rolling update: maxSurge=1, maxUnavailable=0
- Resource requests & limits defined
- ConfigMap for non-sensitive configuration
- Secret for sensitive values
- NodePort Service (Minikube context)

❤️ Health Checks (IMPLEMENTED)
- /health endpoint exposed by application
- Readiness Probe: controls traffic routing to pods
- Liveness Probe: restarts unhealthy containers
- Pods marked READY only after probe success

🔁 Rolling Updates
New pods become Ready before old pods terminate, ensuring zero downtime during deployments.

🚀 Deployment (Local)
minikube start --driver=docker
minikube image load python-k8s-app:latest
kubectl apply -f k8s/
minikube service python-app-service

▶️ One-Command Demo
./demo.sh

