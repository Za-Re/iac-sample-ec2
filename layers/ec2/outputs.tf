output "instance_id" {
  description = "Id of the sample instance (null when enabled = false)."
  value       = one(aws_instance.sample[*].id)
}
