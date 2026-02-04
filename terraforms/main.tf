data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

data "aws_vpc" "default" {
  default = true
}

data "aws_subnet_ids" "default" {
  vpc_id = data.aws_vpc.default.id
}

resource "aws_instance" "strapi" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = var.instance_type
  subnet_id                   = element(data.aws_subnet_ids.default.ids, 0)
  vpc_security_group_ids      = [aws_security_group.strapi.id]
  key_name                    = aws_key_pair.deployer.key_name
  associate_public_ip_address = true

  user_data = templatefile("${path.module}/modules/compute/setup.sh", {
    host               = "0.0.0.0",
    port               = "1337",
    app_keys           = var.app_keys,
    api_token_salt     = var.api_token_salt,
    admin_jwt_secret   = var.admin_jwt_secret,
    transfer_token_salt = var.transfer_token_salt,
    jwt_secret         = var.jwt_secret
  })

  tags = {
    Name = var.project_name
  }
}
