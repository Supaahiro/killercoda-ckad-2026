#!/bin/bash
fail() { echo "FAIL: $*"; exit 1; }
eq() { [ "$1" = "$2" ] || fail "$3: expected '$2', got '$1'"; }
img=$(kubectl get deploy app-v1 -o jsonpath='{.spec.template.spec.containers[0].image}' 2>/dev/null)
eq "$img" "nginx:1.20" "app-v1 image after the rollback"
rev=$(kubectl get deploy app-v1 -o jsonpath='{.metadata.annotations.deployment\.kubernetes\.io/revision}')
[ "${rev:-0}" -ge 3 ] || fail "no update + rollback in the history (revision=$rev)"
kubectl get rs -l app=app-v1 -o jsonpath='{.items[*].spec.template.spec.containers[0].image}' | grep -q 'nginx:1.25' \
  || fail "no rollout to nginx:1.25 found"
exit 0
