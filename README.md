# iii DevOps Internship Assignment

## Architecture
Internet
↓
Public EC2 (52.66.196.175)
├── iii Engine (port 49134)
├── caller-worker (TypeScript)
└── HTTP API (port 3111)
↓ RPC over private network
Private EC2 (10.0.2.78)
└── math-worker (Python)
## What I Built
- VPC with public and private subnets in ap-south-1
- Internet Gateway + Route Tables for public access
- Security Groups: only port 3111/80/443 exposed publicly
- 2 EC2 instances (t2.micro, free tier)
- iii engine routing RPC calls between workers
- JSON HTTP API returning inference results

## Test the API

```bash
curl -X POST http://52.66.196.175:3111/math/add-two-numbers \
  -H "Content-Type: application/json" \
  -d '{"a": 2, "b": 3}'
```

Expected response:
```json
{"c": 5}
```

## Redeploy from Scratch

```bash
git clone https://github.com/komal-sd/iii-devops-assignment.git
cd iii-devops-assignment/terraform
cp terraform.tfvars.example terraform.tfvars
# fill in your values
terraform init
terraform apply
```

## What I Would Harden for Production
- Add NAT Gateway for private subnet outbound access
- Use AWS Secrets Manager for credentials
- Enable CloudWatch logging and alerting
- Restrict SSH to specific IP, not 0.0.0.0/0
- Use HTTPS with ACM certificate

## What I Would Do Differently for 100x Scale
- Replace EC2 with ECS Fargate for auto-scaling
- Add Application Load Balancer in front
- Use SQS queue for request buffering
- Larger instance types for compute-heavy workers
- Multi-AZ deployment for high availability

## Challenges Faced
- KVM not available on t2.micro — solved by running workers directly as Python/Node processes
- Node.js 18 crypto API issue — solved by upgrading to Node.js 20
- Key pair region mismatch — solved by explicitly specifying ap-south-1 region
