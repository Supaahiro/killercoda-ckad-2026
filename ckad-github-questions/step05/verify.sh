#!/bin/bash
fail() { echo "FAIL: $*"; exit 1; }
eq() { [ "$1" = "$2" ] || fail "$3: expected '$2', got '$1'"; }
[ -s /root/my-app.tar ] || fail "/root/my-app.tar not found"
meta=$(tar -xOf /root/my-app.tar manifest.json 2>/dev/null; tar -xOf /root/my-app.tar index.json 2>/dev/null)
echo "$meta" | grep -q 'my-app' || fail "the tarball does not contain image my-app"
echo "$meta" | grep -q '1.0' || fail "the tarball does not contain tag 1.0"
exit 0
