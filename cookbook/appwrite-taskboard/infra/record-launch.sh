#!/usr/bin/env bash
# Recording-friendly launch: the Appwrite project and its API key are
# created ahead of time in the Console (first keys cannot be minted by
# API/provider), and everything else is pre-configured in the stack.
# This script only refreshes the project key from 1Password and runs the
# single `pulumi up` that provisions the rest (including the seeded
# demo login + sample tasks). No organization key is used.
set -euo pipefail
cd "$(dirname "$0")"

export PULUMI_BACKEND_URL="${PULUMI_BACKEND_URL:-file:///tmp/taskboard-backend}"
export PULUMI_CONFIG_PASSPHRASE="${PULUMI_CONFIG_PASSPHRASE:-taskboard-infra-local}"

# Project API key from the password manager (never printed):
pulumi config set --secret appwrite:apiKey \
  "$(op read 'op://Personal/Appwrite taskboard/credential')" >/dev/null

pulumi up --yes

echo
pulumi stack output
