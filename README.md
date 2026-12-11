# Minimal Showroom demo

This example displays one instruction page and the native Showroom terminal. It uses the [RHDP Field-Sourced Content template](https://github.com/rhpds/field-sourced-content-template#showroom).

In **Field Sourced Content – OpenShift**, enter these values and open the Showroom link in the order details when provisioning finishes.

| Setting | Value |
| --- | --- |
| GitOps Repo URL | `https://github.com/fjcloud/rosa-ai-showroom-automation.git` |
| GitOps Revision | `main` |
| GitOps Path | `charts/rosa-showroom` |
| Deploy Showroom? | Enabled |

RHDP deploys Showroom on the catalog environment. The Helm chart publishes the order metadata. Edit `content/modules/ROOT/pages/index.adoc` to change the instructions.
