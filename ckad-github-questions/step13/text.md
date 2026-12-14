# Q13 - NodePort Service

The pods of Deployment `api-backend` (label `app=api`) listen on port `9090`.

Create a Service `api-nodeport` of type **NodePort** that selects `app=api`,
with `port: 80` and `targetPort: 9090`.

<details><summary>Solution</summary>

```
kubectl expose deploy api-backend --name=api-nodeport --type=NodePort --port=80 --target-port=9090
kubectl get svc api-nodeport
curl -s $(kubectl get svc api-nodeport -o jsonpath='{.spec.clusterIP}'):80/hostname
```
</details>
