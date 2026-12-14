#!/bin/bash
fail() { echo "FAIL: $*"; exit 1; }
eq() { [ "$1" = "$2" ] || fail "$3: expected '$2', got '$1'"; }
cj() { kubectl get cronjob backup-job -o jsonpath="$1" 2>/dev/null; }
kubectl get cronjob backup-job >/dev/null 2>&1 || fail "cronjob backup-job not found"
eq "$(cj '{.spec.schedule}')" "*/30 * * * *" "schedule"
eq "$(cj '{.spec.successfulJobsHistoryLimit}')" "3" "successfulJobsHistoryLimit"
eq "$(cj '{.spec.failedJobsHistoryLimit}')" "2" "failedJobsHistoryLimit"
eq "$(cj '{.spec.jobTemplate.spec.activeDeadlineSeconds}')" "300" "activeDeadlineSeconds"
eq "$(cj '{.spec.jobTemplate.spec.template.spec.restartPolicy}')" "Never" "restartPolicy"
[[ "$(cj '{.spec.jobTemplate.spec.template.spec.containers[0].image}')" == busybox* ]] || fail "image is not busybox"
exit 0
