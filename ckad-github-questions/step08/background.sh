#!/bin/bash
kubectl wait --for=condition=Ready nodes --all --timeout=300s
cat > /root/broken-deploy.yaml <<'YAML'
apiVersion: extensions/v1beta1
kind: Deployment
metadata:
  name: broken-app
  namespace: default
spec:
  replicas: 2
  template:
    metadata:
      labels:
        app: myapp
    spec:
      containers:
      - name: web
        image: nginx
YAML
