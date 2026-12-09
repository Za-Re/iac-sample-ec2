variable "name" {
  type        = string
  description = "Name tag of the instance."
  default     = "iac-pipeline-sample"
}

variable "ami_id" {
  type        = string
  description = "AMI id. Changing it replaces the instance (scenario: change with replacement)."
}

variable "instance_type" {
  type        = string
  description = "Instance type. Changing it is an in-place change (scenario: change in place)."
  default     = "t3.micro"
}

variable "subnet_id" {
  type        = string
  description = "Subnet in your sandbox account (any subnet; the default VPC is fine)."
}

variable "region" {
  type        = string
  description = "AWS region."
  default     = "eu-west-1"
}

variable "tags" {
  type        = map(string)
  description = "Extra tags."
  default     = {}
}

variable "environment" {
  type        = string
  description = "Value of the Environment tag put on every resource."
  default     = "sandbox"
}

variable "enabled" {
  type        = bool
  description = "Set to false to destroy the instance through the pipeline. The code stays; only the instance goes. true creates it again."
  default     = true
}
