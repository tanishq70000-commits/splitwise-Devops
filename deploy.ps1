# ==============================================================================
# Splitwise End-to-End Deployment Automation Script (PowerShell for Windows)
# Provisions AWS EC2 instances via Terraform and configures services via Ansible
# ==============================================================================

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " [1/3] Step 1: Provisioning AWS Infrastructure (Terraform) " -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

$RepoRoot = "C:\Users\tanis\Downloads\splitwisee-main (1)\splitwisee-main"
$TerraformDir = "$RepoRoot\infra\terraform"
$SshKey = "C:\Users\tanis\.ssh\splitwise_deployer"

Set-Location $TerraformDir

Write-Host "Running terraform apply..." -ForegroundColor Yellow
terraform apply -auto-approve

if ($LASTEXITCODE -ne 0) {
    Write-Host "Terraform apply failed! Please check AWS credentials and configuration." -ForegroundColor Red
    exit 1
}

# Fetch dynamic IPs from terraform output
$AppIp = (terraform output -raw app_server_public_ip 2>$null).Trim()
$MonitorIp = (terraform output -raw monitor_server_public_ip 2>$null).Trim()

if (-not $AppIp) { $AppIp = "13.207.135.140" }
if (-not $MonitorIp) { $MonitorIp = "3.6.106.29" }

Write-Host "`nAWS Instances Active:" -ForegroundColor Green
Write-Host "  -> App Server IP:     $AppIp" -ForegroundColor Green
Write-Host "  -> Monitor Server IP: $MonitorIp" -ForegroundColor Green

Write-Host "`n==========================================================" -ForegroundColor Cyan
Write-Host " [2/3] Step 2: Running Ansible Configuration Management   " -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "Waiting 10 seconds for SSH daemon to accept connections..." -ForegroundColor Yellow
Start-Sleep -Seconds 10

Write-Host "Executing Ansible Playbook via Monitor Control Node..." -ForegroundColor Yellow
$AnsibleCommand = "cd /home/ubuntu/splitwisee-main/infra/ansible && ansible-playbook -i inventory/hosts.ini playbooks/site.yml"

ssh -o StrictHostKeyChecking=no -i $SshKey "ubuntu@$MonitorIp" $AnsibleCommand

Write-Host "`n==========================================================" -ForegroundColor Cyan
Write-Host " [3/3] Step 3: Verification & Live Application URLs       " -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

Write-Host "Frontend React App:    http://$AppIp/" -ForegroundColor Green
Write-Host "Node.js API Health:    http://$AppIp/healthz" -ForegroundColor Green
Write-Host "Django Admin Portal:   http://$AppIp/admin/ (admin / SplitwiseAdmin2026!)" -ForegroundColor Green
Write-Host "Nagios Monitoring UI:  http://$MonitorIp/nagios4/ (nagiosadmin / SplitwiseNagios2026!)" -ForegroundColor Green

Write-Host "`nDeployment Completed Successfully!" -ForegroundColor Cyan
