# ROSA Showroom automation

This repository uses the [RHDP Field-Sourced Content template](https://github.com/rhpds/field-sourced-content-template) to serve the [AI-Powered Developer Platform on ROSA](https://github.com/fjcloud/rosa-ai-app-platform) instructions in Showroom. The instructions are imported from commit `c3067ed4e270f77b1f78d9254302e1cfc81b64f6`. Act 0 directs participants to the native Showroom terminal and their assigned bastion.

## Order on Red Hat Demo Platform

Open the **Field Sourced Content – OpenShift** catalog item and use these settings.

| Setting | Value |
| --- | --- |
| GitOps Repo URL | `https://github.com/fjcloud/rosa-ai-showroom-automation.git` |
| GitOps Revision | `main` |
| GitOps Path | `charts/rosa-showroom` |
| Deploy Showroom? | Enabled |

Use the Showroom URL in the order details. RHDP builds the guide from `site.yml` and `content/`, and `ui-config.yml` exposes the terminal at `/terminal`. The chart publishes workshop metadata through the RHDP user-info ConfigMap convention.

The full labs require an assigned, compatible ROSA HCP cluster and bastion with AWS and ROSA access. The Field Content OpenShift host runs Showroom. The facilitator provides the separate ROSA lab environment and access details. Check the prerequisites in Act 0 before starting the platform labs.

## Validate locally

```sh
helm lint charts/rosa-showroom
helm template rosa-showroom charts/rosa-showroom --namespace deployed
npx --yes --package @antora/cli@3.1 --package @antora/site-generator@3.1 antora generate site.yml --stacktrace
```

Antora writes the rendered guide to `www/`. The [upstream template](https://github.com/rhpds/field-sourced-content-template#showroom) documents validation with the RHDP Antora container.
