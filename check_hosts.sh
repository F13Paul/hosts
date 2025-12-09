#!/bin/bash

validate_ip_dns(){
   local host_name=$1
   local ip_addr=$2
   local dns_server=$3

   if host "$host_name" "$dns_server" | grep -q "$ip_addr"; then
      echo "[OK] $host_name se mapeaza la $ip_addr pe serverul $dns_server"
   else
      echo "[FAIL] $host_name Nu se mapeaza la $ip_addr pe serverul $dns_server"
   fi
}

echo "Verific asocierea google.com..."
validate_ip_dns "google.com" "142.250.180.14" "8.8.8.8"
