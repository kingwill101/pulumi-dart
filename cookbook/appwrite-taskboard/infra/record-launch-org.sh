#!/usr/bin/env bash
# Organization-mode launch (alternative to record-launch.sh): the Pulumi
# stack manages the project itself. Requires `appwrite:organizationApiKey`
# (+ `appwrite:organizationId`) in stack config, and `appwrite:apiKey`
# holding the same organization key for phase 1.
#
#   Phase 1: pulumi up creates only the project (org key).
#   Then a project API key is minted via the Organization API
#   (POST /organization/projects/{id}/keys) — the TF/Pulumi provider
#   deliberately cannot create keys.
#   Phase 2: pulumi up creates everything else (project key).
set -euo pipefail
cd "$(dirname "$0")"

export PULUMI_BACKEND_URL="${PULUMI_BACKEND_URL:-file:///tmp/taskboard-backend}"
export PULUMI_CONFIG_PASSPHRASE="${PULUMI_CONFIG_PASSPHRASE:-taskboard-infra-local}"

echo "=== Phase 1: create the Appwrite project (organization key) ==="
pulumi config set taskboard:includeProjectResources false >/dev/null
pulumi up --yes

echo
echo "=== Minting the project API key via the Organization API ==="
ORG_ID="$(pulumi config get appwrite:organizationId)"
ENDPOINT="$(pulumi config get appwrite:endpoint)"
ORG_KEY="$(pulumi config get --secret appwrite:organizationApiKey)"
PROJECT_ID="$(pulumi stack output projectId)"

# Scope names per https://appwrite.io/docs/advanced/platform/api-keys#scopes
# plus project.*/platforms.* from the TF provider's API-key scopes guide.
PROJECT_KEY="$(
  curl -s -X POST \
    -H 'Content-Type: application/json' \
    -H 'X-Appwrite-Project: console' \
    -H "X-Appwrite-Organization: $ORG_ID" \
    -H "X-Appwrite-Key: $ORG_KEY" \
    -d '{
      "keyId": "pulumi",
      "name": "pulumi",
      "scopes": [
        "project.read", "project.write",
        "platforms.read", "platforms.write",
        "users.read", "users.write", "sessions.write",
        "teams.read", "teams.write",
        "databases.read", "databases.write",
        "tables.read", "tables.write",
        "columns.read", "columns.write",
        "indexes.read", "indexes.write",
        "rows.read", "rows.write",
        "buckets.read", "buckets.write",
        "files.read", "files.write",
        "sites.read", "sites.write", "log.read", "log.write",
        "functions.read", "functions.write",
        "execution.read", "execution.write",
        "keys.read", "keys.write",
        "rules.read", "rules.write",
        "health.read", "locale.read", "avatars.read",
        "migrations.read", "migrations.write",
        "tokens.read", "tokens.write",
        "webhooks.read", "webhooks.write",
        "vcs.read", "vcs.write"
      ]
    }' \
    "$ENDPOINT/organization/projects/$PROJECT_ID/keys" \
  | python3 -c 'import sys, json; print(json.load(sys.stdin)["secret"])'
)"
echo "project key minted"

pulumi config set --secret appwrite:apiKey "$PROJECT_KEY" >/dev/null
pulumi config set taskboard:includeProjectResources true >/dev/null

echo
echo "=== Phase 2: provision everything else (incl. seeded demo login) ==="
pulumi up --yes

echo
pulumi stack output
