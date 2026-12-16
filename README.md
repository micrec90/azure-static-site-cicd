# Azure Static Hosting with Bicep & GitHub Actions

Automated deployment of static web assets to an Azure Storage `$web` container using Infrastructure as Code (Bicep) and passwordless GitHub Actions authentication (OIDC).

## Architecture
1. Developer pushes changes to `main`.
2. GitHub Actions authenticates to Microsoft Entra ID via OpenID Connect (OIDC).
3. Bicep provisions/updates the Azure Storage Account.
4. GitHub Actions uploads `site/` files to the `$web` blob container.

## Repository Structure
- `infra/` — Bicep templates defining Azure resources
- `site/` — Minimal static HTML files used to verify deployment
- `.github/workflows/` — CI/CD automation pipeline
