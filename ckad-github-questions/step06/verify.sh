#!/bin/bash
fail() { echo "FAIL: $*"; exit 1; }
eq() { [ "$1" = "$2" ] || fail "$3: expected '$2', got '$1'"; }
eq "$(kubectl get deploy web-app -o jsonpath='{.spec.replicas}' 2>/dev/null)" "8" "web-app replicas"
eq "$(kubectl get deploy web-app-canary -o jsonpath='{.spec.replicas}' 2>/dev/null)" "2" "web-app-canary replicas"
eq "$(kubectl get deploy web-app-canary -o jsonpath='{.spec.template.metadata.labels.version}')" "v2" "canary pod label version"
[[ "$(kubectl get deploy web-app-canary -o jsonpath='{.spec.template.spec.containers[0].image}')" == nginx:1.25* ]] || fail "canary image is not nginx:1.25"
sel=$(kubectl get svc web-service -o go-template='{{range $k,$v := .spec.selector}}{{$k}}={{$v}}{{"\n"}}{{end}}' 2>/dev/null)
[ -n "$sel" ] || fail "service web-service not found or without selector"
while IFS='=' read -r k v; do
  [ -z "$k" ] && continue
  for d in web-app web-app-canary; do
    got=$(kubectl get deploy $d -o go-template="{{index .spec.template.metadata.labels \"$k\"}}")
    eq "$got" "$v" "$d pod label $k (must match web-service selector)"
  done
done <<< "$sel"
exit 0
