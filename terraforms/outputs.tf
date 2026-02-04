output "public_ip" {
  description = "Public IP of the Strapi EC2 instance"
  value       = aws_instance.strapi.public_ip
}

output "public_dns" {
  description = "Public DNS of the instance"
  value       = aws_instance.strapi.public_dns
}

output "ssh_command" {
  description = "SSH command to connect to the instance"
  value       = "ssh -i ${local_file.private_key.filename} ubuntu@${aws_instance.strapi.public_ip}"
}

output "private_key_file" {
  value = local_file.private_key.filename
}
