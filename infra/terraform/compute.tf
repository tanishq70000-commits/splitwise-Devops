data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_key_pair" "auth" {
  key_name   = var.key_name
  public_key = file(var.public_key_path)

  tags = {
    Name = var.key_name
  }
}

resource "aws_instance" "app_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.app_instance_type
  subnet_id     = aws_subnet.public.id

  vpc_security_group_ids = [aws_security_group.app_sg.id]
  key_name               = aws_key_pair.auth.key_name

  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = "gp3"
    delete_on_termination = true

    tags = {
      Name = "splitwise-app-root-vol"
    }
  }

  tags = {
    Name = "splitwise-app-server"
    Role = "app"
  }
}

resource "aws_instance" "monitor_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.monitor_instance_type
  subnet_id     = aws_subnet.public.id

  vpc_security_group_ids = [aws_security_group.monitor_sg.id]
  key_name               = aws_key_pair.auth.key_name

  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = "gp3"
    delete_on_termination = true

    tags = {
      Name = "splitwise-monitor-root-vol"
    }
  }

  tags = {
    Name = "splitwise-monitor-server"
    Role = "monitor"
  }
}

resource "aws_eip" "app_eip" {
  domain   = "vpc"
  instance = aws_instance.app_server.id

  depends_on = [aws_internet_gateway.gw]

  tags = {
    Name = "splitwise-app-eip"
  }
}

resource "aws_eip" "monitor_eip" {
  domain   = "vpc"
  instance = aws_instance.monitor_server.id

  depends_on = [aws_internet_gateway.gw]

  tags = {
    Name = "splitwise-monitor-eip"
  }
}
