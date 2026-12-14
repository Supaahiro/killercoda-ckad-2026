#!/bin/bash
fail() { echo "FAIL: $*"; exit 1; }
eq() { [ "$1" = "$2" ] || fail "$3: expected '$2', got '$1'"; }
kubectl -n audit get sa log-sa >/dev/null 2>&1 || fail "serviceaccount log-sa not found"
kubectl -n audit get role log-role >/dev/null 2>&1 || fail "role log-role not found"
eq "$(kubectl -n audit get rolebinding log-rb -o jsonpath='{.roleRef.name}' 2>/dev/null)" "log-role" "rolebinding log-rb roleRef"
[[ " $(kubectl -n audit get rolebinding log-rb -o jsonpath='{.subjects[?(@.kind=="ServiceAccount")].name}') " == *" log-sa "* ]] || fail "log-rb does not bind log-sa"
for v in get list watch; do
  eq "$(kubectl auth can-i $v pods -n audit --as=system:serviceaccount:audit:log-sa)" "yes" "log-sa can $v pods"
done
eq "$(kubectl -n audit get pod log-collector -o jsonpath='{.spec.serviceAccountName}' 2>/dev/null)" "log-sa" "log-collector serviceAccountName"
exit 0
