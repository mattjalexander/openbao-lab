#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

SSH_HOST_CA_KEY="$(op read 'op://Homelab/ssh-host-ca/private_key')"
export SSH_HOST_CA_KEY

exec ansible-playbook site.yml "$@"
