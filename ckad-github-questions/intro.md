# CKAD Practice

16 exam-style questions, one per step.

**How it works**

1. Each step prepares its own resources in the background when it opens (allow a few seconds).
2. Solve the task in the terminal on the right.
3. Press **Check**. The next question unlocks only when the cluster is in the expected state.

Everything is in the `default` namespace unless the question says otherwise.
Each question has a hidden **Solution**: try without it first.

Useful at the start:

```
alias k=kubectl
export do="--dry-run=client -o yaml"
```{{exec}}
