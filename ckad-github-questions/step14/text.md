# Q14 - Ingress

Service `web-deploy-svc` exposes Deployment `web-deploy` on port `8080`.

Create an Ingress `web-ingress`:

- host `web.example.com`
- path `/`, `pathType: Prefix`
- backend `web-deploy-svc:8080`

<details><summary>Solution</summary>

```
kubectl create ingress web-ingress --rule="web.example.com/*=web-deploy-svc:8080"
kubectl get ingress web-ingress -o yaml
```

With `/*` you get `path: /` + `pathType: Prefix`; with just `/` you get `Exact`.
</details>
