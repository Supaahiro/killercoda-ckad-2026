# Q16 - Requests and limits under a quota

Namespace `prod` has a ResourceQuota. Create in `prod` a Pod `resource-pod` (image `nginx:latest`) with:

- requests: `cpu: 100m`, `memory: 128Mi`
- limits: **half** of the quota's `limits.cpu` and `limits.memory`

<details><summary>Solution</summary>

```
kubectl describe quota -n prod     # limits.cpu 8, limits.memory 16Gi
kubectl run resource-pod -n prod --image=nginx:latest --dry-run=client -o yaml > pod.yaml
```

```yaml
    resources:
      requests:
        cpu: 100m
        memory: 128Mi
      limits:
        cpu: "4"
        memory: 8Gi
```

`kubectl apply -f pod.yaml`
</details>
