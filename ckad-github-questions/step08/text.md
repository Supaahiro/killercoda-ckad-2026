# Q8 - Broken Deployment YAML

The manifest `/root/broken-deploy.yaml` does not apply. Fix it (in the file) and create Deployment `broken-app` with 2 replicas.

```
kubectl apply -f /root/broken-deploy.yaml
```{{exec}}

<details><summary>Solution</summary>

Two errors: an API version that no longer exists, and the missing selector.

```yaml
apiVersion: apps/v1
...
spec:
  replicas: 2
  selector:
    matchLabels:
      app: myapp
```

`kubectl explain deployment | head` shows the correct group/version.
</details>
