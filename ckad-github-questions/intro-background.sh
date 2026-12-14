#!/bin/bash
# Prepare tools needed later (Q5 needs podman or docker).
kubectl wait --for=condition=Ready nodes --all --timeout=300s
if ! command -v podman >/dev/null && ! command -v docker >/dev/null; then
  (apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y podman) >/var/log/ckad-podman-install.log 2>&1
fi
touch /tmp/.ckad-intro-done
