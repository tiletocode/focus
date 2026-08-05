#!/usr/bin/env sh

set -eu

: "${WHATAP_LICENSE:?WHATAP_LICENSE is required}"
: "${WHATAP_HOST:?WHATAP_HOST is required}"
: "${WHATAP_PCODE:?WHATAP_PCODE is required}"

category="node_resource"
diskenabled="false"
nicenabled="false"

exec ./focus -license "$WHATAP_LICENSE" \
    -category "$category" \
    -pcode "$WHATAP_PCODE" -server.host "$WHATAP_HOST" \
    -sys \
    -sys.disk.enabled "$diskenabled" \
    -sys.net.enabled "$nicenabled"
