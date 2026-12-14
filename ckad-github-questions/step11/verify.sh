#!/bin/bash
fail() { echo "FAIL: $*"; exit 1; }
eq() { [ "$1" = "$2" ] || fail "$3: expected '$2', got '$1'"; }
eq "$(kubectl get deploy secure-app -o jsonpath='{.spec.template.spec.securityContext.runAsUser}' 2>/dev/null)" "1000" "pod securityContext.runAsUser"
caps=$(kubectl get deploy secure-app -o jsonpath='{.spec.template.spec.containers[0].securityContext.capabilities.add[*]}')
[[ " $caps " == *" NET_ADMIN "* ]] || fail "NET_ADMIN missing from the container capabilities"
exit 0
