#!/bin/bash
kubectl wait --for=condition=Ready nodes --all --timeout=300s
kubectl create ns network-demo --dry-run=client -o yaml | kubectl apply -f -
kubectl -n network-demo run frontend --image=nginx --labels="role=wrong-frontend" 2>/dev/null || true
kubectl -n network-demo run backend --image=nginx --labels="role=wrong-backend" 2>/dev/null || true
kubectl -n network-demo run database --image=nginx --labels="role=wrong-db" 2>/dev/null || true
cat <<YAML | kubectl apply -f -
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: deny-all
  namespace: network-demo
spec:
  podSelector: {}
  policyTypes:
  - Ingress
  - Egress
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-frontend-to-backend
  namespace: network-demo
spec:
  podSelector:
    matchLabels:
      role: backend
  policyTypes:
  - Ingress
  ingress:
  - from:
    - podSelector:
        matchLabels:
          role: frontend
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-backend-to-db
  namespace: network-demo
spec:
  podSelector:
    matchLabels:
      role: db
  policyTypes:
  - Ingress
  ingress:
  - from:
    - podSelector:
        matchLabels:
          role: backend
YAML
