---
name: terraform-plan
description: Run Terraform plan and analyze changes
argument-hint: "[workspace]"
disable-model-invocation: true
user-invocable: true
---
Run terraform init + plan. Parse output. Highlight destructive changes (destroy/replace) prominently. Flag security group, IAM, and database changes. Report resources to create/modify/destroy.
