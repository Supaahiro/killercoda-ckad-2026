#!/bin/bash
kubectl wait --for=condition=Ready nodes --all --timeout=300s
kubectl create deploy api-deploy --image=nginx --dry-run=client -o yaml | kubectl apply -f -
