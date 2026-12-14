#!/bin/bash
fail() { echo "FAIL: $*"; exit 1; }
eq() { [ "$1" = "$2" ] || fail "$3: expected '$2', got '$1'"; }
r() { kubectl -n prod get pod resource-pod -o jsonpath="{.spec.containers[0].resources$1}" 2>/dev/null; }
kubectl -n prod get pod resource-pod >/dev/null 2>&1 || fail "pod resource-pod not found in prod"
eq "$(r .requests.cpu)" "100m" "requests.cpu"
eq "$(r .requests.memory)" "128Mi" "requests.memory"
eq "$(r .limits.cpu)" "4" "limits.cpu"
eq "$(r .limits.memory)" "8Gi" "limits.memory"
exit 0
