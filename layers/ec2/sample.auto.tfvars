# Values for YOUR sandbox account. Terraform loads *.auto.tfvars by itself, so the pipeline needs no -var flags.
# These are not secrets, but they are specific to one account and region: fill them in (guide, step 5).
ami_id        = "ami-01552ab9e4036d558"    # aws ssm get-parameter --name /aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64 --query Parameter.Value --output text
subnet_id     = "subnet-0226f267d1fd80b18" # aws ec2 describe-subnets --filters Name=default-for-az,Values=true --query 'Subnets[0].SubnetId' --output text
instance_type = "t3.micro"
enabled       = true
