# Strapi on EC2 — Terraform Deployment ✅

A lightweight Terraform project that provisions an EC2 instance (Ubuntu 22.04) and installs Strapi in development mode. Designed for quick dev/testing with an opinionated setup (uses SQLite, listens on port 1337).

---

## Key points 🔧
- Uses Canonical Ubuntu 22.04 AMI dynamically.
- Default instance: **t3.small** (2GB RAM) — required for `npm install` in development mode.
- Security group exposes **22**, **80**, **443**, and **1337**.
- Terraform generates an SSH keypair by default and writes the private key into the `terraforms/` folder.

## Task - creating VM using Terraform ⚡
Prerequisites: AWS credentials configured, Terraform v1.0+

1. Change into the terraform folder:

   ```bash
   cd terraforms/
   ```
2. (Optional) Copy and edit variables:

   ```bash
   cp terraform.tfvars.example terraform.tfvars
   # edit terraform.tfvars to set region, secrets, or key_name
   ```
3. Init, plan, apply:

   ```bash
   terraform init
   terraform plan
   terraform apply
   ```
4. After apply, Terraform prints the SSH command and public IP. Wait ~10–15 minutes for the user-data script to finish (npm install can take time).

SSH example:

```bash
ssh -i terraforms/<KEY_NAME>.pem ubuntu@<PUBLIC_IP>
```

Visit Strapi: http://<PUBLIC_IP>:1337

---

## Files 🗂️
- `terraforms/provider.tf` — AWS provider + required providers
- `terraforms/variables.tf` — inputs
- `terraforms/main.tf` — instance & AMI lookup
- `terraforms/security.tf` — security group
- `terraforms/keypair.tf` — key generation and local private key file
- `terraforms/outputs.tf` — useful outputs (IP, SSH cmd)
- `terraforms/modules/compute/setup.sh` — user_data script that installs Node, clones starter and starts Strapi
- `terraform.tfvars.example` — example variables

## Configuration — Environment Variables ⚙️
The setup script creates a `.env` file with the following defaults (suitable for development):

- `HOST` — `0.0.0.0` (accessible from external IP)
- `PORT` — `1337`
- `NODE_ENV` — `development`
- `DATABASE` — `sqlite` (uses `.tmp/data.db`)

> For production, configure additional secrets in `terraform.tfvars` (or via your secrets manager):

```bash
app_keys            = "your-secure-key"
api_token_salt      = "your-secure-salt"
admin_jwt_secret    = "your-jwt-secret"
transfer_token_salt = "your-transfer-salt"
jwt_secret          = "your-jwt-secret"
```
> **Note:** For production use, replace these example values with secure, randomly-generated secrets and avoid committing them to source control.

---

## Troubleshooting & Notes ⚠️
- npm install killed? Use **t3.small** or larger (t3.micro has ~1GB RAM and often fails).
- If Strapi reports missing uploads: the script ensures `/opt/strapi/public/uploads` and `.tmp` exist.
- Logs: check systemd and cloud-init logs on the instance:
  - `systemctl status strapi`
  - `journalctl -u strapi -f`
  - `/var/log/cloud-init-output.log`

> For production use: adapt storage (S3), use a managed DB, and add proper secrets management. This repo is intended for development and testing only.

---

## Cleanup 🧹
```bash
cd terraforms
terraform destroy
```

