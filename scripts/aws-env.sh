#!/usr/bin/env bash
# Source this file in the bastion shell that will run the workshop.
if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  printf 'Run: source scripts/aws-env.sh\n' >&2
  exit 1
fi

set_workshop_aws_env() {
  local access_key="${AWS_ACCESS_KEY_ID:-}" secret_key="${AWS_SECRET_ACCESS_KEY:-}"
  local session_token="${AWS_SESSION_TOKEN:-}" region="${AWS_REGION:-${AWS_DEFAULT_REGION:-}}"

  if [[ -z "$access_key" || -z "$secret_key" ]]; then
    printf 'Enter the AWS credentials assigned to your seat in RHDP.\n' >&2
    IFS= read -rs -p 'AWS access key ID: ' access_key || return 1
    printf '\n' >&2
    IFS= read -rs -p 'AWS secret access key: ' secret_key || return 1
    printf '\n' >&2
    IFS= read -rs -p 'AWS session token (Enter if none): ' session_token || return 1
    printf '\n' >&2
  fi
  if [[ -z "$region" ]]; then
    IFS= read -r -p 'AWS region: ' region || return 1
  fi
  if [[ -z "$access_key" || -z "$secret_key" || ! "$region" =~ ^[a-z][a-z](-[a-z0-9]+)+-[0-9]+$ ]]; then
    printf 'An AWS key pair and a valid region are required.\n' >&2
    return 1
  fi

  export PATH="$HOME/.local/bin:$PATH"
  export AWS_ACCESS_KEY_ID="$access_key" AWS_SECRET_ACCESS_KEY="$secret_key"
  export AWS_REGION="$region" AWS_DEFAULT_REGION="$region"
  if [[ -n "$session_token" ]]; then
    export AWS_SESSION_TOKEN="$session_token"
  else
    unset AWS_SESSION_TOKEN
  fi
}

set_workshop_aws_env
