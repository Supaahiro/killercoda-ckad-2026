# Done!

You completed all 16 questions.

Questions that are worth repeating until they are automatic:
- Q3/Q4 (RBAC): `kubectl auth can-i ... --as=system:serviceaccount:<ns>:<sa>`
- Q6 (canary): the labels of the pod template, not of the Deployment, decide what a Service selects
- Q14/Q15 (Ingress): `kubectl create ingress` with `host/path*=svc:port` for `pathType: Prefix`
