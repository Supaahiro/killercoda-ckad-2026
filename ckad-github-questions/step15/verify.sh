#!/bin/bash
fail() { echo "FAIL: $*"; exit 1; }
eq() { [ "$1" = "$2" ] || fail "$3: expected '$2', got '$1'"; }
i() { kubectl get ingress api-ingress -o jsonpath="$1" 2>/dev/null; }
eq "$(i '{.spec.rules[0].http.paths[0].path}')" "/api" "path"
eq "$(i '{.spec.rules[0].http.paths[0].pathType}')" "Prefix" "pathType"
eq "$(i '{.spec.rules[0].http.paths[0].backend.service.name}')" "api-svc" "backend service"
eq "$(i '{.spec.rules[0].http.paths[0].backend.service.port.number}')" "8080" "backend port"
grep -q 'pathType: *Prefix' /root/fix-ingress.yaml || fail "fix /root/fix-ingress.yaml as well"
exit 0
