# ROSA Workshop for RHDP Showroom

This repository displays the instructions from [AI-Powered Developer Platform on ROSA](https://github.com/fjcloud/rosa-ai-app-platform) in Showroom. Act 0 explains how to prepare AWS access on the assigned bastion.

In **Field Sourced Content – OpenShift**, enter these values and open the Showroom link in the order details when provisioning finishes.

| Setting | Value |
| --- | --- |
| GitOps Repo URL | `https://github.com/fjcloud/rosa-ai-showroom-automation.git` |
| GitOps Revision | `main` |
| GitOps Path | `charts/rosa-showroom` |
| Deploy Showroom? | Enabled |

## Prepare AWS access on the bastion

From the assigned Linux bastion, clone this repository and run the following from its root:

```bash
bash scripts/install-aws-cli.sh
source scripts/aws-env.sh
aws sts get-caller-identity --query Account --output text
```

The installer places AWS CLI v2 in `~/.local/bin`. The environment helper uses the keys and region from the current shell when available. It prompts for the assigned RHDP values if needed. These exports apply to the current shell and its child processes.

The Showroom terminal can run in a separate container. Use the assigned ROSA bastion for the workshop commands. The exercises require a compatible ROSA HCP environment with the prerequisites listed in Act 0.
