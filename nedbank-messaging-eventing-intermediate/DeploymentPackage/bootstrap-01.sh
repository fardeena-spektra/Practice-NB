#!/bin/bash
# =====================================================================
# CloudLabs CSE bootstrap — Messaging & Eventing — Messaging Operations & Automation (Intermediate)
# BUILD NOTE: seed the scenario for this assessment on the Lab VM.
# What the candidate does: Configure a Kafka topic and consumer group for a given throughput target; automate a broker health check; diagnose a seeded message-loss or lag fault.
# Modules: IBM MQ; Apache Kafka and KSQL; Elastic and Logstash; Ansible; Python; OpenShift and Kubernetes; Git and CI/CD (Azure DevOps).
# Follow the reference bootstrap pattern (idempotent, logs to /var/log/cloudlabs-bootstrap.log).
# =====================================================================
set -uo pipefail
exec > >(tee -a /var/log/cloudlabs-bootstrap.log) 2>&1
echo "[bootstrap] starting $(date -u)"
# TODO: install Messaging & Eventing components and seed LabFiles for the tasks above.
echo "[bootstrap] done $(date -u)"
