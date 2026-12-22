#!/bin/sh
set -eu
case "${1:-help}" in
  interfaces) ip -brief address ;;
  routes) ip route show ;;
  counters) cat /proc/net/dev ;;
  dns) cat /etc/resolv.conf ;;
  sockets) ss -s ;;
  links) ip -s link ;;
  health) ip -brief link && ip route show default && ss -s ;;
  help) echo 'Odus ToolKit • local diagnostics'
        echo 'odus otk <health | interfaces | routes | counters | dns | sockets | links>' ;;
  *) echo 'Unknown diagnostic. Run odus otk help.' >&2; exit 2 ;;
esac
