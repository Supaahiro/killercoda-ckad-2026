# Q9 - Rolling update and rollback

Deployment `app-v1` uses `nginx:1.20`.

1. Update the image to `nginx:1.25` and wait for the rollout to finish
2. Then roll back to the previous version

<details><summary>Solution</summary>

```
kubectl set image deploy/app-v1 nginx=nginx:1.25
kubectl rollout status deploy/app-v1
kubectl rollout undo deploy/app-v1
kubectl rollout history deploy/app-v1
```
</details>
