#!/bin/bash
fail() { echo "FAIL: $*"; exit 1; }
eq() { [ "$1" = "$2" ] || fail "$3: expected '$2', got '$1'"; }
s() { kubectl get svc api-nodeport -o jsonpath="$1" 2>/dev/null; }
eq "$(s '{.spec.type}')" "NodePort" "api-nodeport type"
eq "$(s '{.spec.ports[0].port}')" "80" "port"
eq "$(s '{.spec.ports[0].targetPort}')" "9090" "targetPort"
eq "$(s '{.spec.selector.app}')" "api" "selector app"
exit 0
