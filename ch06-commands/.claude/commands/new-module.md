---
description: Scaffold a new Terraform module with team standards baked in
argument-hint: <module-name> <resource-type>
allowed-tools: Write, Edit
model: claude-3-5-sonnet-20241022
---

<!-- last-reviewed: 2025-01, cc-version: 1.x, owner: @platform -->

Scaffold a new Terraform module named **$1** for resource type **$2**.

Create the following files under `modules/$1/`. Write them to disk — do not echo contents as chat output.

**`modules/$1/versions.tf`** — pin providers tightly:
