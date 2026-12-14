# Q2 - CronJob

Create a CronJob `backup-job` in `default`:

- schedule: every 30 minutes (`*/30 * * * *`)
- image `busybox:latest`, command `echo "Backup completed"`
- `successfulJobsHistoryLimit: 3`, `failedJobsHistoryLimit: 2`
- each Job must be killed after 300 seconds (`activeDeadlineSeconds`)
- `restartPolicy: Never`

<details><summary>Solution</summary>

```
kubectl create cronjob backup-job --image=busybox:latest --schedule="*/30 * * * *" \
  --dry-run=client -o yaml -- sh -c 'echo "Backup completed"' > cj.yaml
```

Add to `cj.yaml`:

```yaml
spec:
  successfulJobsHistoryLimit: 3
  failedJobsHistoryLimit: 2
  jobTemplate:
    spec:
      activeDeadlineSeconds: 300
      template:
        spec:
          restartPolicy: Never
```

`kubectl apply -f cj.yaml`
</details>
