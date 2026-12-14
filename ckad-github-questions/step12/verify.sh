#!/bin/bash
fail() { echo "FAIL: $*"; exit 1; }
eq() { [ "$1" = "$2" ] || fail "$3: expected '$2', got '$1'"; }
kubectl get svc web-svc -o jsonpath='{.spec.selector}' | grep -q wrongapp && fail "the selector still contains wrongapp"
eps=$(kubectl get endpointslices -l kubernetes.io/service-name=web-svc -o jsonpath='{.items[*].endpoints[*].addresses[*]}')
[ -n "$eps" ] || fail "web-svc has no endpoints"
exit 0
