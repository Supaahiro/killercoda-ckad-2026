#!/bin/bash
kubectl wait --for=condition=Ready nodes --all --timeout=300s
kubectl create ns audit --dry-run=client -o yaml | kubectl apply -f -
cat <<'YAML' | kubectl apply -f -
apiVersion: v1
kind: Pod
metadata:
  name: log-collector
  namespace: audit
spec:
  serviceAccountName: default
  containers:
  - name: collector
    image: curlimages/curl:latest
    command:
    - sh
    - -c
    - |
      SA=/var/run/secrets/kubernetes.io/serviceaccount
      while true; do
        out=$(curl -s --cacert $SA/ca.crt -H "Authorization: Bearer $(cat $SA/token)" https://kubernetes.default.svc/api/v1/namespaces/audit/pods)
        case "$out" in
          *PodList*) echo "OK: request to /api/v1/namespaces/audit/pods allowed" ;;
          *) echo "$out" | grep '"message"' ;;
        esac
        sleep 10
      done
YAML
