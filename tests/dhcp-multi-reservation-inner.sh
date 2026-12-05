#!/bin/sh
set -eu
cd /workspace
apk add -q --no-cache dnsmasq
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export LFW_HOSTS_DIR="$tmp/hosts" LFW_LEASES="$tmp/leases" LFW_DNSMASQ_CONF="$tmp/dnsmasq.conf" BODY="$tmp/body"
mkdir "$LFW_HOSTS_DIR"; touch "$LFW_LEASES"
printf 'dhcp-hostsdir=%s\n' "$LFW_HOSTS_DIR" >"$LFW_DNSMASQ_CONF"
. ./lib/common.sh
. ./lib/dhcp.sh
lan_ifaces(){ printf 'eth1\neth2\n'; }
iface_ips(){ case "$1" in eth1) echo 192.0.2.1/24;; eth2) echo 198.51.100.1/24;; esac; }
dnsmasq_reload(){ :; }
log_op(){ :; }
req(){ printf '%s\n' "$1" >"$BODY"; }
mac=02:00:00:00:00:01
req '{"mac":"02:00:00:00:00:01","ip":"192.0.2.10","hostname":"demo"}'; op_reservation_add
req '{"mac":"02:00:00:00:00:01","ip":"198.51.100.10","hostname":"demo"}'; op_reservation_add
reservations_json | jq -e 'length==2 and ([.[].ip]|sort)==["192.0.2.10","198.51.100.10"]' >/dev/null
req '{"mac":"02:00:00:00:00:01","ip":"192.0.2.11","previousIp":"192.0.2.10","hostname":"demo"}'; op_reservation_add
reservations_json | jq -e 'length==2 and ([.[].ip]|sort)==["192.0.2.11","198.51.100.10"]' >/dev/null
req '{"mac":"02:00:00:00:00:02","ip":"192.0.2.11"}'; if (op_reservation_add) 2>/dev/null; then exit 1; fi
req '{"mac":"02:00:00:00:00:01"}'; if (op_reservation_delete) 2>/dev/null; then exit 1; fi
req '{"mac":"02:00:00:00:00:01","ip":"192.0.2.11"}'; op_reservation_delete
req '{"mac":"02:00:00:00:00:02","hostname":"hostnameonly"}'; op_reservation_add
reservations_json | jq -e 'length==2 and any(.[]; .ip=="" and .hostname=="hostnameonly")' >/dev/null
req '{"mac":"02:00:00:00:00:02","ip":""}'; op_reservation_delete
reservations_json | jq -e 'length==1 and .[0].ip=="198.51.100.10"' >/dev/null
echo 'PASS: scoped MAC reservations, exact edits/deletes, duplicate rejection and hostname-only records'
