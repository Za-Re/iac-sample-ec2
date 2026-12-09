# Sample layer: one small EC2 instance. It exists only to exercise the pipeline:
# create, change in place, replace, import and destroy, all through pull requests.
# No account ids and no secrets here. Values come from sample.auto.tfvars.

resource "aws_instance" "sample" {
  # The on/off switch. enabled = false destroys the instance through the pipeline; the code stays.
  count = var.enabled ? 1 : 0

  ami           = var.ami_id        # changing it REPLACES the instance (destroy + create)
  instance_type = var.instance_type # changing it is an IN-PLACE update (same instance id)
  subnet_id     = var.subnet_id

  # No public IP, no key pair: nobody logs in. The instance only has to exist to prove the pipeline.
  associate_public_ip_address = false

  metadata_options {
    http_tokens = "required" # IMDSv2 only
  }

  root_block_device {
    # Encrypted with the AWS-managed EBS key. If the launch fails with a KMS error in your account,
    # see "Troubleshooting" in the guide (some organizations restrict that key).
    encrypted = true
  }

  tags = merge(var.tags, {
    Name      = var.name
    ManagedBy = "terraform-iac-pipeline"
  })
}
