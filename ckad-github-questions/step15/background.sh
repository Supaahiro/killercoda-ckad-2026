#!/bin/bash
kubectl wait --for=condition=Ready nodes --all --timeout=300s
kubectl get deploy api-deploy >/dev/null 2>&1 || kubectl create deploy api-deploy --image=nginx
kubectl expose deploy api-deploy --name=api-svc --port=8080 --target-port=80 --dry-run=client -o yaml | kubectl apply -f -
cat > /root/fix-ingress.yaml <<'YAML'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: api-ingress
  namespace: default
spec:
  rules:
  - http:
      paths:
      - path: /api
        pathType: InvalidType
        backend:
          service:
            name: api-svc
            port:
              number: 8080
YAML
