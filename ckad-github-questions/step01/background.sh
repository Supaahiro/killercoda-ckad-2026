#!/bin/bash
kubectl wait --for=condition=Ready nodes --all --timeout=300s
cat <<YAML | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: api-server
  namespace: default
spec:
  replicas: 1
  selector:
    matchLabels:
      app: api-server
  template:
    metadata:
      labels:
        app: api-server
    spec:
      containers:
      - name: nginx
        image: nginx:latest
        env:
        - name: DB_USER
          value: "admin"
        - name: DB_PASS
          value: "Secret123!"
YAML
