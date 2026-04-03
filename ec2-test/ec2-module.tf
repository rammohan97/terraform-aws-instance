module "demo_ec2" {
    source = "../terraform-aws-instance"
    ami_id = var.ami_id
    sg_ids = var.sg_ids
    instance_type = var.instance_type

    tags = var.tags
}

output "public_ip" {
  description = "The public IP address of the instance."
  value       = module.demo_ec2.public_ip
}

output "private_ip" {
  description = "The private IP address of the instance."
  value       = module.demo_ec2.private_ip
}