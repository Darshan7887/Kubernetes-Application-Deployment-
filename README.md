🚀 Kubernetes Application Deployment – Assignment 2

📌 Overview
Production-style deployment of a Dockerized Python application on Kubernetes (Minikube). The project demonstrates containerization, configuration management, health checks, rolling updates, and service exposure following Kubernetes best practices.

🏗️ Architecture
User → NodePort Service → Kubernetes Deployment (2 replicas) → Pods → Flask App

📂 Structure
app/        → Python application
docker/     → Dockerfile
k8s/        → Deployment, Service, ConfigMap, Secret
demo.sh     → One-command demo

🐳 Docker
- Base image: python:3.11-slim
- Lightweight, secure, no secrets baked into image
- Built locally and loaded into Minikube

☸️ Kubernetes
- Deployment (apps/v1) with 2 replicas
- Rolling update: maxSurge=1, maxUnavailable=0
- Resource requests & limits defined
- ConfigMap for non-sensitive config
- Secret for sensitive values
- NodePort Service (Minikube context)

❤️ Health Checks
- Readiness Probe: controls traffic routing
- Liveness Probe: enables self-healing restarts
- Ensures reliability and zero downtime

🔁 Rolling Updates
New pods become ready before old pods terminate, guaranteeing uninterrupted service during deployments.

🚀 Deployment (Local)
minikube start --driver=docker
minikube image load python-k8s-app:latest
kubectl apply -f k8s/
minikube service python-app-service

▶️ One-Command Demo
./demo.sh

