#!/usr/bin/env bash

### Vars
homenet="net"
sleep_time=1m

### Function to get current network name
get_network_name() {
  nmcli | grep "wlp1s0: connected to" | awk '{print $NF}'
}

while true; do
  network_name=$(get_network_name)

  if [[ "$network_name" == *"$homenet"* ]]; then
    echo "[$(date)] Currently connected to: '$network_name'"
    echo "[$(date)] Stopping TS:"
    tailscale down
  else
    echo "[$(date)] Current network status: '$network_name'"
    echo "[$(date)] Starting TS:"
    tailscale up
  fi

  echo "[$(date)] Script will now sleep for $sleep_time"
  sleep $sleep_time

  echo "[$(date)] Sleep finished, restarting script"
  printf "\n =============================================================== \n \n"
done
