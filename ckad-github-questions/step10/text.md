# Q10 - Readiness probe

Add a **readinessProbe** to the container of Deployment `api-deploy`:

- HTTP GET on path `/ready`, port `8080`
- `initialDelaySeconds: 5`, `periodSeconds: 10`

(The new pods will not become Ready, because nginx listens on 80: that is expected.)

<details><summary>Solution</summary>

`kubectl edit deploy api-deploy`, under `containers[0]`:

```yaml
readinessProbe:
  httpGet:
    path: /ready
    port: 8080
  initialDelaySeconds: 5
  periodSeconds: 10
```
</details>
