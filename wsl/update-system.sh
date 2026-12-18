#!/bin/bash
# System and package update for the Ubuntu WSL distribution.
# Install:  sudo install -m 0755 wsl/update-system.sh /usr/local/sbin/update-system
# Run:      sudo update-system
# Triggered manually; WSL is not always running.

set -uo pipefail

if (( EUID != 0 )); then
  echo "Error: update-system must run as root (sudo update-system)." >&2
  exit 1
fi

if [[ ! -r /etc/os-release ]]; then
  echo "Error: unable to identify the operating system." >&2
  exit 1
fi

# shellcheck disable=SC1091
. /etc/os-release
if [[ "$ID" != ubuntu ]]; then
  printf 'Error: expected Ubuntu, found %s.\n' "${PRETTY_NAME:-unknown}" >&2
  exit 1
fi

for command in apt-get flock; do
  command -v "$command" >/dev/null || {
    printf "Error: '%s' is required.\n" "$command" >&2
    exit 1
  }
done

mkdir -p /run/lock
exec 9>/run/lock/update-system.lock
if ! flock --wait 900 9; then
  echo "Error: another system update is still running." >&2
  exit 1
fi

prefix_output_with_timestamp() {
  local line

  while IFS= read -r line || [[ -n "$line" ]]; do
    printf '%s %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$line"
  done
}

# Keep a log of earlier runs while still printing output.
log_file=/var/log/update-system.log
exec > >(prefix_output_with_timestamp | tee -a "$log_file")
exec 2>&1

echo "Starting system update on ${PRETTY_NAME}."

export APT_LISTCHANGES_FRONTEND=none
export DEBIAN_FRONTEND=noninteractive
export NEEDRESTART_MODE=a

# Wait for apt-daily/unattended-upgrades instead of failing on the dpkg lock.
apt_options=(-o DPkg::Lock::Timeout=900)

update_status=0
apt-get "${apt_options[@]}" update || update_status=$?
if (( update_status == 0 )); then
  apt-get "${apt_options[@]}" \
    -o Dpkg::Options::=--force-confdef \
    -o Dpkg::Options::=--force-confold \
    -y dist-upgrade || update_status=$?
fi
if (( update_status == 0 )); then
  apt-get "${apt_options[@]}" -y autoremove --purge || update_status=$?
fi
if (( update_status == 0 )); then
  apt-get "${apt_options[@]}" autoclean || update_status=$?
fi

# Snaps only work when WSL runs systemd with snapd active.
if command -v snap >/dev/null && snap version >/dev/null 2>&1; then
  snap refresh || {
    status=$?
    (( update_status != 0 )) || update_status=$status
  }
fi

if [[ -e /run/reboot-required || -e /var/run/reboot-required ]]; then
  echo "A restart is required. Close WSL work, then run 'wsl --shutdown' in Windows."
else
  echo "No reboot-required marker was found."
fi

if (( update_status == 0 )); then
  echo "System update finished."
else
  printf 'System update failed with status %s.\n' "$update_status"
fi

exit "$update_status"
