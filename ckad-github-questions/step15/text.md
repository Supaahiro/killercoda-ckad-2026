# Q15 - Fix an Ingress pathType

The manifest `/root/fix-ingress.yaml` is rejected by the API server:

```
kubectl apply -f /root/fix-ingress.yaml
```{{exec}}

Fix the file so that `/api` and everything below it is routed to `api-svc:8080`, then create the Ingress `api-ingress`.

<details><summary>Solution</summary>

Valid values: `Exact`, `Prefix`, `ImplementationSpecific`. To match `/api/...` you need `Prefix`:

```
sed -i 's/pathType: InvalidType/pathType: Prefix/' /root/fix-ingress.yaml
kubectl apply -f /root/fix-ingress.yaml
```
</details>
