# Q11 - Security context

Change Deployment `secure-app`:

- at **Pod** level: `runAsUser: 1000`
- at **container** level: add the capability `NET_ADMIN`

(nginx running as UID 1000 may crash: we only check the configuration.)

<details><summary>Solution</summary>

`kubectl edit deploy secure-app`:

```yaml
spec:
  template:
    spec:
      securityContext:
        runAsUser: 1000
      containers:
      - name: nginx
        securityContext:
          capabilities:
            add: ["NET_ADMIN"]
```

Capabilities exist **only** in the container securityContext.
</details>
