# Q1 - Secret from hardcoded env vars

Deployment `api-server` has the credentials written in clear text in its env vars.

1. Create a Secret `db-credentials` with the keys `DB_USER=admin` and `DB_PASS=Secret123!`
2. Change Deployment `api-server` so that `DB_USER` and `DB_PASS` are read from the Secret (`valueFrom.secretKeyRef`) and no longer hardcoded.

<details><summary>Solution</summary>

```
kubectl create secret generic db-credentials --from-literal=DB_USER=admin --from-literal='DB_PASS=Secret123!'
kubectl set env deploy/api-server --from=secret/db-credentials
```

`kubectl set env --from` replaces each variable with a `secretKeyRef`. With `kubectl edit deploy api-server` the result is:

```yaml
env:
- name: DB_USER
  valueFrom:
    secretKeyRef:
      name: db-credentials
      key: DB_USER
- name: DB_PASS
  valueFrom:
    secretKeyRef:
      name: db-credentials
      key: DB_PASS
```
</details>
