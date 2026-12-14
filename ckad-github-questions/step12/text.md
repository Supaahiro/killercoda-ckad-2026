# Q12 - Fix a Service selector

Service `web-svc` has no endpoints. Fix its selector so that it sends traffic to the pods of Deployment `web-app`.

<details><summary>Solution</summary>

```
kubectl get deploy web-app -o jsonpath='{.spec.template.metadata.labels}'; echo
kubectl patch svc web-svc -p '{"spec":{"selector":{"app":"web-app"}}}'
kubectl get endpointslices -l kubernetes.io/service-name=web-svc
```

Note: `patch` merges the selector; if there were other keys to remove, use `kubectl edit`.
</details>
