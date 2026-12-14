#!/bin/bash
fail() { echo "FAIL: $*"; exit 1; }
eq() { [ "$1" = "$2" ] || fail "$3: expected '$2', got '$1'"; }
eq "$(kubectl -n monitoring get pod metrics-pod -o jsonpath='{.spec.serviceAccountName}' 2>/dev/null)" "monitor-sa" "metrics-pod serviceAccountName"
exit 0
