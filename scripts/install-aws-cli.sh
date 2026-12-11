#!/usr/bin/env bash
set -euo pipefail

case "$(uname -s):$(uname -m)" in
  Linux:x86_64) arch=x86_64 ;;
  Linux:aarch64|Linux:arm64) arch=aarch64 ;;
  *) printf 'AWS CLI installation requires x86_64 or ARM64 Linux.\n' >&2; exit 1 ;;
esac

bin_dir="$HOME/.local/bin"
install_dir="$HOME/.local/aws-cli"
if existing=$(PATH="$bin_dir:$PATH" aws --version 2>/dev/null) && [[ "$existing" == aws-cli/2.* ]]; then
  printf '%s\n' "$existing"
  exit
fi

for tool in curl unzip; do
  command -v "$tool" >/dev/null || { printf 'Missing prerequisite: %s\n' "$tool" >&2; exit 1; }
done

staging=$(mktemp -d)
trap 'rm -rf -- "$staging"' EXIT
curl --fail --silent --show-error --location --retry 2 \
  "https://awscli.amazonaws.com/awscli-exe-linux-${arch}.zip" -o "$staging/aws.zip"
unzip -q "$staging/aws.zip" -d "$staging"
mkdir -p "$bin_dir"
installer_args=(--bin-dir "$bin_dir" --install-dir "$install_dir")
if [[ -x "$install_dir/v2/current/bin/aws" ]]; then
  installer_args+=(--update)
fi
"$staging/aws/install" "${installer_args[@]}"
"$bin_dir/aws" --version
