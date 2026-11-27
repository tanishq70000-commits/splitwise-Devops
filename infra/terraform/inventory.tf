resource "local_file" "ansible_inventory" {
  content = templatefile("${path.module}/templates/hosts.ini.tftpl", {
    app_public_ip      = aws_eip.app_eip.public_ip
    app_private_ip     = aws_instance.app_server.private_ip
    monitor_public_ip  = aws_eip.monitor_eip.public_ip
    monitor_private_ip = aws_instance.monitor_server.private_ip
  })

  filename        = "${path.module}/../ansible/inventory/hosts.ini"
  file_permission = "0644"
}
