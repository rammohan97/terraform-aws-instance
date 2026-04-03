output "public_ip" {
  description = "The public IP address of the instance."
  value       = aws_instance.example.public_ip
}

output "private_ip" {
  description = "The private IP address of the instance."
  value       = aws_instance.example.private_ip
}