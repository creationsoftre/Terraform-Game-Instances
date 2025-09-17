# Terraform: Game & App EC2 Factory

**Tagline:** One Terraform stack to spin up **EC2 instances for games and services** (e.g., FiveM, Minecraft, Valheim, generic app hosts) with consistent networking, tagging, and outputs.

**Tech:** Terraform • AWS EC2 • (optionally) Security Groups, IAM Roles, User Data (cloud‑init) • Remote State (S3/Dynamo optional)

---

## Reason why I created this

I built a reusable Terraform module that turns **simple variables** into a correctly‑provisioned EC2 server for games or general workloads. It demonstrates **cloud infrastructure as code**, **parameterized environments**, and **sane defaults** (naming, tags, security) while staying flexible for different instance types and AMIs. It’s designed to be read and extended by a team—clear variables, clear outputs, and production‑ready patterns.

---

## What it does

- Provisions an **EC2 instance** using your chosen AMI, size, VPC/Subnet, and key pair.
- Applies consistent **tags** for cost tracking and discovery (e.g., `project`, `environment`, `game`).
- Exposes **outputs** (instance ID, public IP/DNS) so you can connect or hand off to Ansible/Docker.
- Supports **user_data** to bootstrap game servers (install dependencies, open ports, fetch configs).
- Ships with sensible **Security Group** rules you can extend per game (e.g., FiveM 30120/UDP, Minecraft 25565/TCP).

> variables are documented, defaults are safe, and the code is split into `main.tf`, `variables.tf`, and `output.tf` for clarity.

---

## Repo layout

- `main.tf` — core resources (EC2 instance, security group, tags, user data).  
- `variables.tf` — all inputs with types, defaults, and descriptions.  
- `output.tf` — outputs (IDs, addresses) to wire into deploy tools or DNS.  

---

## Variables

| Name                      | Type                                                                                               | Default                                                                                                                       | Description                                                |
| ------------------------- | -------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------- |
| vpc_cidr_block            | string
  description = "Subnet cider block"                                                        |                                                                                                                               | Subnet cider block                                         |
| instance_tenancy          | string
  description = " A tenancy option for instances launched into the VPC."                    |                                                                                                                               | A tenancy option for instances launched into the VPC.      |
| enable_dns_support        | string
  description = "A boolean flag to enable/disable DNS support in the VPC."                  |                                                                                                                               | A boolean flag to enable/disable DNS support in the VPC.   |
| enable_dns_hostnames      | string
  description = "A boolean flag to enable/disable DNS hostnames in the VPC."                |                                                                                                                               | A boolean flag to enable/disable DNS hostnames in the VPC. |
| vpc_tag_name              | string
  description = "name for vpc tag"                                                          |                                                                                                                               | name for vpc tag                                           |
| subnet_cidr_block         | string
  description = "public subnet cider block"                                                 |                                                                                                                               | public subnet cider block                                  |
| subnet_tag_name           | string
  description = "name for public subnet tag"                                                |                                                                                                                               | name for public subnet tag                                 |
| rt_route                  | string
  default     = "0.0.0.0/0"
  description = "Route Table Route. Default value is 0.0.0.0/0" | 0.0.0.0/0                                                                                                                     | Route Table Route. Default value is 0.0.0.0/0              |
| route_table_tag_name      | string
  description = "name for route table tag"                                                  |                                                                                                                               | name for route table tag                                   |
| internet_gateway_tag_name | string
  description = "name for internet gateway tag"                                             |                                                                                                                               | name for internet gateway tag                              |
| server_ingress_rules      |                                                                                                    | [
    {
      port = 22
      proto = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "SSH Access for web server" | SSH Access for web server                                  |
| availability_zone         | string
  description = "public availability zone"                                                  |                                                                                                                               | public availability zone                                   |

---

## Outputs

| Name      | Description        |
| --------- | ------------------ |
| vpc_id    | The ID for the VPC |
| subnet_id |                    |

---

## Quick start

```bash
# 1) Authenticate to AWS (env vars or profile)
export AWS_PROFILE=your-profile

# 2) Set project values (override via tfvars)
cat > game.auto.tfvars <<'EOF'
game          = "fivem"         # or "minecraft", "valheim", "generic"
environment   = "dev"
instance_type = "t3.medium"
key_name      = "your-keypair"
# optional: ami_id, vpc_id, subnet_id, allowed_cidrs, user_data, additional_tags
EOF

# 3) Init & apply
terraform init
terraform plan
terraform apply
```

When complete, Terraform will print instance coordinates (ID, public IP/DNS). Use those to connect or point DNS.

---

## Example: FiveM server (UDP 30120)

```hcl
game          = "fivem"
instance_type = "t3.medium"
allowed_cidrs = ["0.0.0.0/0"]
user_data     = file("userdata/fivem-cloudinit.sh") # installs artifacts & opens ports
additional_tags = { service = "TwinPeaksRP" }
```

## Example: Minecraft (TCP 25565)

```hcl
game          = "minecraft"
instance_type = "t3.small"
allowed_cidrs = ["0.0.0.0/0"]
user_data     = file("userdata/minecraft-cloudinit.sh")
additional_tags = { service = "FiveMCarClub" }
```

## Example: Generic app host

```hcl
game          = "generic"
instance_type = "t3.micro"
allowed_cidrs = ["your.ip.addr/32"]
user_data     = file("userdata/docker-host.sh")
```

> Adjust the Security Group section in `main.tf` to tailor ports per game. Keep ingress least‑privilege in prod.

---

## Ops notes & guardrails

- **Idempotent IaC:** Terraform tracks drift and lets you review changes via `plan` before apply.
- **Least privilege:** Use an IAM role/user with EC2‑only rights for this workspace; store state in S3+Dynamo for teams.
- **Imaging strategy:** Prefer a **hardened AMI** or bootstrap scripts in `user_data` for repeatable installs.
- **Tagging:** Consistent tags drive cost allocation and clean inventories.
- **Backups:** For stateful games, attach EBS or externalize world data to S3/EFS; snapshot on schedule.

---

## What I’d improve next

- **Modules per game:** Extract `fivem`, `minecraft`, `valheim` into child modules with port maps & canned user_data.
- **Packer + AMI:** Bake golden images to cut bootstrap time and reduce config drift.
- **ASG/Spot:** Add Auto Scaling Group w/ mixed On‑Demand + Spot for cost efficiency (for multi‑node games).
- **DNS & SSL:** Optional Route 53 records and ALB/NLB where appropriate.
- **CI:** GitHub Actions pipeline to run `terraform fmt/validate/plan` on PRs.

---

*Generated on 2025-09-17 04:23 UTC.*
