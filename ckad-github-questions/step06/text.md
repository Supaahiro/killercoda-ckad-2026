# Q6 - Canary deployment

Deployment `web-app` (5 replicas) is exposed by Service `web-service`.

Split the traffic 80/20 between the current version and a canary:

1. Scale `web-app` to **8** replicas
2. Create Deployment `web-app-canary` with **2** replicas, image `nginx:1.25`
3. Canary pods must have the label `version=v2` and must receive traffic from `web-service` (do not modify the Service)

<details><summary>Solution</summary>

```
kubectl get svc web-service -o jsonpath='{.spec.selector}'; echo   # app=web-app
kubectl scale deploy web-app --replicas=8
kubectl create deploy web-app-canary --image=nginx:1.25 --replicas=2 --dry-run=client -o yaml > canary.yaml
```

In `canary.yaml` set **both** `spec.selector.matchLabels` and `spec.template.metadata.labels` to:

```yaml
app: web-app
version: v2
```

```
kubectl apply -f canary.yaml
kubectl get endpointslices -l kubernetes.io/service-name=web-service
```

Labelling the Deployment object (`kubectl label deploy ...`) is **not** enough: the Service selects pods.
</details>
