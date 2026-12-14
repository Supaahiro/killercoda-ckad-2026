#!/bin/bash
fail() { echo "FAIL: $*"; exit 1; }
eq() { [ "$1" = "$2" ] || fail "$3: expected '$2', got '$1'"; }
i() { kubectl get ingress web-ingress -o jsonpath="$1" 2>/dev/null; }
eq "$(i '{.spec.rules[0].host}')" "web.example.com" "host"
eq "$(i '{.spec.rules[0].http.paths[0].path}')" "/" "path"
eq "$(i '{.spec.rules[0].http.paths[0].pathType}')" "Prefix" "pathType"
eq "$(i '{.spec.rules[0].http.paths[0].backend.service.name}')" "web-deploy-svc" "backend service"
eq "$(i '{.spec.rules[0].http.paths[0].backend.service.port.number}')" "8080" "backend port"
exit 0
