output "app_server_public_ip" {
  description = "Elastic Public IP address of the app-server"
  value       = aws_eip.app_eip.public_ip
}

output "app_server_private_ip" {
  description = "Private IP address of the app-server"
  value       = aws_instance.app_server.private_ip
}

output "monitor_server_public_ip" {
  description = "Elastic Public IP address of the monitor-server"
  value       = aws_eip.monitor_eip.public_ip
}

output "monitor_server_private_ip" {
  description = "Private IP address of the monitor-server"
  value       = aws_instance.monitor_server.private_ip
}

output "ssh_app_server" {
  description = "SSH command to connect to app-server"
  value       = "ssh -i <path-to-private-key> ubuntu@${aws_eip.app_eip.public_ip}"
}

output "ssh_monitor_server" {
  description = "SSH command to connect to monitor-server"
  value       = "ssh -i <path-to-private-key> ubuntu@${aws_eip.monitor_eip.public_ip}"
}

output "app_url" {
  description = "Public URL for Splitwise web application"
  value       = "http://${aws_eip.app_eip.public_ip}"
}

output "node_health_check_url" {
  description = "Public URL for Node.js API health check"
  value       = "http://${aws_eip.app_eip.public_ip}/healthz"
}

output "django_admin_url" {
  description = "Public URL for Django admin dashboard"
  value       = "http://${aws_eip.app_eip.public_ip}/admin/"
}

output "nagios_url" {
  description = "Public URL for Nagios Core monitoring dashboard"
  value       = "http://${aws_eip.monitor_eip.public_ip}/nagios4/"
}
