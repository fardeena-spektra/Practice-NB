#!/bin/bash
# =====================================================================
# CloudLabs CSE bootstrap — Secure File Transfer — File Transfer Operations & Automation (Intermediate)
# BUILD NOTE: seed the scenario for this assessment on the Lab VM.
# What the candidate does: Automate onboarding of a transfer partner; apply encryption and credential-handling standards; diagnose a seeded failed-transfer incident end to end.
# Modules: IBM Sterling File Gateway (SFG); Connect:Direct; Git and CI/CD (Azure DevOps); Ansible; PowerShell; Infrastructure as Code and Terraform; Chef.
# Follow the reference bootstrap pattern (idempotent, logs to /var/log/cloudlabs-bootstrap.log).
# =====================================================================
set -uo pipefail
exec > >(tee -a /var/log/cloudlabs-bootstrap.log) 2>&1
echo "[bootstrap] starting $(date -u)"
# TODO: install Secure File Transfer components and seed LabFiles for the tasks above.
echo "[bootstrap] done $(date -u)"
