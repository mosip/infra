# dns-specific values. zone_id / cluster_env_domain come from ./common.tfvars.
#
# Subdomains live in ../profile.yml (subdomain_public / subdomain_internal) —
# the single source for both this component and the data-centre path. Set
# subdomain_public / subdomain_internal here only to override them.
#
# Everything below is optional.

# mosip-lite: all app hosts CNAME to api-internal (VPN / private nginx).
# Apex mosip-lite.mosip.net is still created by the dns module as a CNAME
# to api-internal.<domain>.
subdomain_public   = []
subdomain_internal = [
  "prereg",
  "activemq",
  "kibana",
  "admin",
  "regclient",
  "minio",
  "kafka",
  "iam",
  "postgres",
  "pmp",
  "pmp-revamp",
  "resident",
  "compliance",
  "esignet",
  "smtp",
  "signup",
  "healthservices",
  "injicertify",
  "injiverify",
  "injiweb",
  "inji-datashare",
]

# Both api and api-internal A records → nginx private IP.
nginx_public_ip  = "10.0.15.84"
nginx_private_ip = "10.0.15.84"

# Let's Encrypt DNS-01 challenges for *.mosip-lite.mosip.net + apex.
# Remove after the wildcard cert is issued if the values are no longer needed.
extra_records = {
  acme_challenge = {
    name            = "_acme-challenge.mosip-lite.mosip.net"
    type            = "TXT"
    records = [
      "-lRvZ6vDTszjV-zh9RUJGMJk6bJShxSwygh19lmPxIU",
      "IxjhPM6Wyf_7CyfTT2bnfrwJ3FqsAJLSrgWjls7pMhI",
    ]
    allow_overwrite = true
  }
}
