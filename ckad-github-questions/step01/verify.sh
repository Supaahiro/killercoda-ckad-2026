#!/bin/bash
fail() { echo "FAIL: $*"; exit 1; }
eq() { [ "$1" = "$2" ] || fail "$3: expected '$2', got '$1'"; }
u=$(kubectl get secret db-credentials -o jsonpath='{.data.DB_USER}' 2>/dev/null | base64 -d)
p=$(kubectl get secret db-credentials -o jsonpath='{.data.DB_PASS}' 2>/dev/null | base64 -d)
eq "$u" "admin" "secret db-credentials DB_USER"
eq "$p" 'Secret123!' "secret db-credentials DB_PASS"
envfrom=$(kubectl get deploy api-server -o jsonpath='{.spec.template.spec.containers[0].envFrom[*].secretRef.name}')
for k in DB_USER DB_PASS; do
  val=$(kubectl get deploy api-server -o jsonpath="{.spec.template.spec.containers[0].env[?(@.name==\"$k\")].value}")
  [ -z "$val" ] || fail "$k is still hardcoded"
  ref=$(kubectl get deploy api-server -o jsonpath="{.spec.template.spec.containers[0].env[?(@.name==\"$k\")].valueFrom.secretKeyRef.name}")
  [ "$ref" = "db-credentials" ] || [[ " $envfrom " == *" db-credentials "* ]] || fail "$k is not read from db-credentials"
done
exit 0
