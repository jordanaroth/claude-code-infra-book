#!/usr/bin/env bash
# Extracted from *Claude Code for Infrastructure* by Jordan Roth.
# Adapt to your repo — do not copy blindly into production.

# Mode 1: Anthropic API key — fine for local dev, bad for shared CI
# Billed per-token to whoever owns the key
export ANTHROPIC_API_KEY="sk-ant-..."

# Mode 2: Claude Pro/Max subscription — good for individual engineers
# Login via browser flow: claude auth login
# Not viable for CI runners

# Mode 3: Amazon Bedrock — right answer for most regulated AWS estates
# Prompts never leave your AWS data-residency boundary
# IAM controls which roles/users can invoke the model
export CLAUDE_CODE_USE_BEDROCK=1
export AWS_REGION="us-east-1"   # must match the region where your Bedrock model is enabled
# Then authenticate via your normal AWS credential chain (aws-vault, instance role, OIDC)

# Mode 4: Google Vertex AI — same logic for GCP estates
export CLAUDE_CODE_USE_VERTEX=1
export CLOUD_ML_REGION="us-central1"
# Authenticate via gcloud ADC or Workload Identity
