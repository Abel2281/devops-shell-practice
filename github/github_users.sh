#!/bin/bash

###########################################
# Author: Abel S Mathew
# Date 11th-June-2026
# This script is used to list all the users who have read only access to the repository
###########################################

token=$GITHUB_TOKEN
owner=$1
repo=$2

echo ""

# Users with Read access
echo "=============== Read Access Users =================="
curl -sL \
  -H "Accept: application/vnd.github+json" \
  -H "Authorization: Bearer $token" \
  -H "X-GitHub-Api-Version: 2026-03-10" \
  https://api.github.com/repos/$owner/$repo/collaborators \
  | jq -r '.[] | select(.permissions.pull==true) | .login'

echo ""

# Users with Write access
echo "=============== Write Access Users ===================="
curl -sL \
  -H "Accept: application/vnd.github+json" \
  -H "Authorization: Bearer $token" \
  -H "X-GitHub-Api-Version: 2026-03-10" \
  https://api.github.com/repos/$owner/$repo/collaborators \
  | jq -r '.[] | select(.permissions.push==true) | .login'

echo ""

# Admin Users
echo "================= Admin users ====================="
curl -sL \
  -H "Accept: application/vnd.github+json" \
  -H "Authorization: Bearer $token" \
  -H "X-GitHub-Api-Version: 2026-03-10" \
  https://api.github.com/repos/$owner/$repo/collaborators \
  | jq -r '.[] | select(.permissions.admin==true) | .login'

echo ""
