resource "aws_security_group" "monitor_sg" {
  name        = "splitwise-monitor-sg"
  description = "Security group for splitwise Nagios monitoring server"
  vpc_id      = aws_vpc.main.id

  # SSH restricted to admin CIDR
  ingress {
    description = "SSH from admin CIDR"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }

  # Nagios Web UI restricted to admin CIDR
  ingress {
    description = "Nagios Web UI from admin CIDR"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }

  # Outbound internet access
  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "splitwise-monitor-sg"
  }
}

resource "aws_security_group" "app_sg" {
  name        = "splitwise-app-sg"
  description = "Security group for splitwise application server"
  vpc_id      = aws_vpc.main.id

  # SSH restricted to admin CIDR and monitor-server
  ingress {
    description     = "SSH from admin CIDR and monitor-server"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    cidr_blocks     = [var.admin_cidr]
    security_groups = [aws_security_group.monitor_sg.id]
  }

  # Public HTTP traffic (SPA frontend, API proxy)
  ingress {
    description = "HTTP web traffic from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Public HTTPS traffic
  ingress {
    description = "HTTPS web traffic from anywhere"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # NRPE port 5666 strictly restricted to monitor-server SG
  ingress {
    description     = "NRPE monitoring agent from monitor server"
    from_port       = 5666
    to_port         = 5666
    protocol        = "tcp"
    security_groups = [aws_security_group.monitor_sg.id]
  }

  # ICMP ping from monitor-server for host check
  ingress {
    description     = "ICMP ping from monitor server"
    from_port       = -1
    to_port         = -1
    protocol        = "icmp"
    security_groups = [aws_security_group.monitor_sg.id]
  }

  # Outbound internet access (Neon DB, package repos, etc.)
  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "splitwise-app-sg"
  }
}
