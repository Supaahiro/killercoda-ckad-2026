#!/bin/bash
fail() { echo "FAIL: $*"; exit 1; }
eq() { [ "$1" = "$2" ] || fail "$3: expected '$2', got '$1'"; }
rp() { kubectl get deploy api-deploy -o jsonpath="{.spec.template.spec.containers[0].readinessProbe$1}" 2>/dev/null; }
eq "$(rp .httpGet.path)" "/ready" "readinessProbe path"
eq "$(rp .httpGet.port)" "8080" "readinessProbe port"
eq "$(rp .initialDelaySeconds)" "5" "initialDelaySeconds"
eq "$(rp .periodSeconds)" "10" "periodSeconds"
exit 0
