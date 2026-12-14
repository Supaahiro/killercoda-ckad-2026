#!/bin/bash
fail() { echo "FAIL: $*"; exit 1; }
eq() { [ "$1" = "$2" ] || fail "$3: expected '$2', got '$1'"; }
grep -qE '^apiVersion:[[:space:]]*apps/v1[[:space:]]*$' /root/broken-deploy.yaml || fail "fix apiVersion in /root/broken-deploy.yaml"
eq "$(kubectl get deploy broken-app -o jsonpath='{.spec.replicas}' 2>/dev/null)" "2" "broken-app replicas"
eq "$(kubectl get deploy broken-app -o jsonpath='{.spec.selector.matchLabels.app}')" "myapp" "broken-app selector"
exit 0
