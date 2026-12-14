# Q4 - Pod with the wrong ServiceAccount

Pod `metrics-pod` in namespace `monitoring` needs to **list pods** but gets *Forbidden*.

Several ServiceAccounts, Roles and RoleBindings already exist in `monitoring`.
Make `metrics-pod` use the ServiceAccount that grants what it needs, **following least privilege**.
Do not create new RBAC objects.

<details><summary>Solution</summary>

```
kubectl -n monitoring get sa,role,rolebinding -o wide
kubectl -n monitoring describe role metrics-reader full-access view-only
```

`monitor-sa` → `metrics-reader` (get/list/watch pods) is the right one; `admin-sa` works too but grants everything.

```
kubectl -n monitoring get pod metrics-pod -o yaml > p.yaml
# serviceAccountName: monitor-sa
kubectl replace --force -f p.yaml
```
</details>
