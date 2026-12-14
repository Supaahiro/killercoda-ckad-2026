# Q3 - ServiceAccount, Role, RoleBinding

Pod `log-collector` in namespace `audit` cannot list pods. Look at its logs:

```
kubectl logs -n audit log-collector
```{{exec}}

1. Create a ServiceAccount `log-sa` in `audit`
2. Create a Role `log-role` with `get`, `list`, `watch` on `pods`
3. Create a RoleBinding `log-rb` that binds `log-role` to `log-sa`
4. Make Pod `log-collector` run with `log-sa`

<details><summary>Solution</summary>

```
kubectl -n audit create sa log-sa
kubectl -n audit create role log-role --verb=get,list,watch --resource=pods
kubectl -n audit create rolebinding log-rb --role=log-role --serviceaccount=audit:log-sa
kubectl auth can-i list pods -n audit --as=system:serviceaccount:audit:log-sa

# serviceAccountName cannot be changed on a running Pod: recreate it
kubectl -n audit get pod log-collector -o yaml > pod.yaml
# edit pod.yaml: spec.serviceAccountName: log-sa
kubectl replace --force -f pod.yaml
```
</details>
