# Q7 - NetworkPolicy and pod labels

In namespace `network-demo` there are the pods `frontend`, `backend`, `database` and some NetworkPolicies.

Without modifying the NetworkPolicies, change **only the pod labels** so that traffic is allowed
`frontend → backend → database`.

<details><summary>Solution</summary>

```
kubectl -n network-demo get netpol -o yaml | grep -A3 -E 'podSelector|from'
kubectl -n network-demo label pod frontend role=frontend --overwrite
kubectl -n network-demo label pod backend  role=backend  --overwrite
kubectl -n network-demo label pod database role=db       --overwrite
kubectl -n network-demo get pods --show-labels
```
</details>
