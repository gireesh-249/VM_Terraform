resource "tls_private_key" "deployer" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "random_id" "id" {
  byte_length = 4
}

resource "aws_key_pair" "deployer" {
  key_name   = length(trim(var.key_name)) > 0 ? var.key_name : "strapi-key-${random_id.id.hex}"
  public_key = tls_private_key.deployer.public_key_openssh
}

resource "local_file" "private_key" {
  content       = tls_private_key.deployer.private_key_pem
  filename      = "${var.key_name}.pem"
  file_permission = "0600"
}
