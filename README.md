# CKAD 2026 - Killercoda scenarios

`ckad-github-questions/` is an interactive Killercoda scenario with 16 CKAD exam-style questions:
one question per step, and **Check** lets you move on only if the cluster state is correct.

## Structure

```
ckad-github-questions/
  index.json              # steps, scripts, image (kubernetes-kubeadm-1node)
  intro.md / finish.md
  intro-background.sh     # waits for the cluster, installs podman (needed for Q5)
  stepNN/text.md          # question + hidden solution
  stepNN/background.sh    # creates the question's resources when the step opens
  stepNN/verify.sh        # run by "Check": exit 0 = correct
```

## Publish

1. Push this repository to GitHub (the scenario folder must stay at the top level).
2. On https://killercoda.com/creator → *Repository* connect the GitHub repo
   (follow the instructions: deploy key + webhook).
3. On every push Killercoda reimports the scenarios; this one will be at
   `https://killercoda.com/<your-user>/scenario/ckad-github-questions`.

## Test a verify locally

On any cluster, after running the step's `background.sh` and solving it:

```
bash ckad-github-questions/step06/verify.sh && echo PASS
```

The scripts print `FAIL: <reason>` to explain what is wrong.
