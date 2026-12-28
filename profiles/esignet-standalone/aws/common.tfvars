# ============================================================
# Shared values — eSignet standalone profile, AWS
# ============================================================
# Loaded with -var-file by every AWS component root
# (terraform/implementations/aws/<component>), before that
# component's own ./<component>.tfvars. Roots ignore values they
# don't declare (Terraform prints an "undeclared variable" warning,
# which is expected here).
# ============================================================

# Environment name — tags every resource and names the Ansible hosts
cluster_name = "<cluster-name>"

# eSignet's domain (ex: esignet.xyz.net)
cluster_env_domain = "<cluster-env-domain>"

# Email-ID used by certbot to notify SSL certificate expiry via email
mosip_email_id = "<email-id>"

# SSH login key name for AWS node instances (ex: my-ssh-key)
ssh_key_name = "<ssh-key-name>"

# The AWS region for resource creation
aws_provider_region = "ap-south-1"

# The Route 53 hosted zone ID
zone_id = "<route53_zone_id>"

## UBUNTU 24.04
# The Amazon Machine Image ID for the cluster nodes
ami = "ami-0ad21ae1d0696ad58"

## UBUNTU 26.04 (ap-south-1)
# The nginx node's AMI. The nginx TLS policy (TLS 1.3 only, post-quantum
# hybrid key exchange, mosip/infra#605) needs OpenSSL 3.5, which Ubuntu 26.04
# ships; the nginx playbook stops on an older release. Empty = ami above.
# AMI IDs differ per region; find the current one with:
#   aws ssm get-parameter --region <region> --query Parameter.Value --output text \
#     --name /aws/service/canonical/ubuntu/server/26.04/stable/current/amd64/hvm/ebs-gp3/ami-id
# Changing it on an existing environment replaces the nginx instance.
nginx_ami = "ami-0e3c0368ae603fc18"

# VPC Configuration - Existing VPC to use (discovered by Name tag)
vpc_name = "<vpc-name>"

# Security group CIDRs
network_cidr   = "172.31.0.0/16" # Use your actual VPC CIDR (private range; AWS default VPC)
WIREGUARD_CIDR = "172.31.0.0/16" # Use your actual WireGuard VPN CIDR (private range)
