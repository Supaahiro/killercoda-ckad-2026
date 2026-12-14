#!/bin/bash
kubectl wait --for=condition=Ready nodes --all --timeout=300s
kubectl create ns monitoring --dry-run=client -o yaml | kubectl apply -f -
for sa in monitor-sa wrong-sa admin-sa; do
  kubectl -n monitoring create sa $sa --dry-run=client -o yaml | kubectl apply -f -
done
cat <<'YAML' | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: metrics-reader
  namespace: monitoring
rules:
- apiGroups: [""]
  resources: ["pods"]
  verbs: ["get", "list", "watch"]
---
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: full-access
  namespace: monitoring
rules:
- apiGroups: ["*"]
  resources: ["*"]
  verbs: ["*"]
---
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: view-only
  namespace: monitoring
rules:
- apiGroups: [""]
  resources: ["pods"]
  verbs: ["get"]
YAML
kubectl -n monitoring create rolebinding monitor-binding --role=metrics-reader --serviceaccount=monitoring:monitor-sa --dry-run=client -o yaml | kubectl apply -f -
kubectl -n monitoring create rolebinding admin-binding --role=full-access --serviceaccount=monitoring:admin-sa --dry-run=client -o yaml | kubectl apply -f -
cat <<'YAML' | kubectl apply -f -
apiVersion: v1
kind: Pod
metadata:
  name: metrics-pod
  namespace: monitoring
spec:
  serviceAccountName: wrong-sa
  containers:
  - name: metrics
    image: curlimages/curl:latest
    command:
    - sh
    - -c
    - |
      SA=/var/run/secrets/kubernetes.io/serviceaccount
      while true; do
        out=$(curl -s --cacert $SA/ca.crt -H "Authorization: Bearer $(cat $SA/token)" https://kubernetes.default.svc/api/v1/namespaces/monitoring/pods)
        case "$out" in
          *PodList*) echo "OK: request to /api/v1/namespaces/monitoring/pods allowed" ;;
          *) echo "$out" | grep '"message"' ;;
        esac
        sleep 10
      done
YAML
