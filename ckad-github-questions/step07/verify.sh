#!/bin/bash
fail() { echo "FAIL: $*"; exit 1; }
eq() { [ "$1" = "$2" ] || fail "$3: expected '$2', got '$1'"; }
eq "$(kubectl -n network-demo get pod frontend -o jsonpath='{.metadata.labels.role}' 2>/dev/null)" "frontend" "frontend role label"
eq "$(kubectl -n network-demo get pod backend -o jsonpath='{.metadata.labels.role}' 2>/dev/null)" "backend" "backend role label"
eq "$(kubectl -n network-demo get pod database -o jsonpath='{.metadata.labels.role}' 2>/dev/null)" "db" "database role label"
exit 0
