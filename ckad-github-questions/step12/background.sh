#!/bin/bash
kubectl wait --for=condition=Ready nodes --all --timeout=300s
kubectl get deploy web-app >/dev/null 2>&1 || kubectl create deploy web-app --image=nginx
cat <<YAML | kubectl apply -f -
apiVersion: v1
kind: Service
metadata:
  name: web-svc
  namespace: default
spec:
  selector:
    app: wrongapp
  ports:
  - port: 80
    targetPort: 80
YAML
