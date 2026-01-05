#!/bin/bash

echo "🚀 Kubernetes Assignment 2 - Demo Start"
echo "--------------------------------------"

echo "📦 Checking Pods..."
kubectl get pods || exit 1

echo ""
echo "🌐 Checking Services..."
kubectl get svc || exit 1

echo ""
echo "🔁 Verifying Deployment Rollout..."
kubectl rollout status deployment/python-app || exit 1

echo ""
echo "🌍 Opening Application..."
minikube service python-app-service
