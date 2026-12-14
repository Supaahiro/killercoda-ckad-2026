#!/bin/bash
kubectl wait --for=condition=Ready nodes --all --timeout=300s
kubectl create deploy web-app --image=nginx:1.20 --replicas=5 --dry-run=client -o yaml | kubectl apply -f -
kubectl label deploy web-app version=v1 --overwrite
kubectl expose deploy web-app --name=web-service --port=80 --target-port=80 --dry-run=client -o yaml | kubectl apply -f -
