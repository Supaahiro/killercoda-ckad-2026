#!/bin/bash
kubectl wait --for=condition=Ready nodes --all --timeout=300s
kubectl create deploy app-v1 --image=nginx:1.20 --dry-run=client -o yaml | kubectl apply -f -
