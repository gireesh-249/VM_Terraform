locals {
  ssh_private_key_path = "${path.module}/${aws_key_pair.deployer.key_name}.pem"
}
