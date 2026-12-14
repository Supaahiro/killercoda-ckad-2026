#!/bin/bash
kubectl wait --for=condition=Ready nodes --all --timeout=300s
kubectl create deploy web-deploy --image=nginx --dry-run=client -o yaml | kubectl apply -f -
kubectl expose deploy web-deploy --name=web-deploy-svc --port=8080 --target-port=80 --dry-run=client -o yaml | kubectl apply -f -
