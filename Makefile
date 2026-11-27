.PHONY: help init plan apply configure deploy destroy lint vault-encrypt vault-decrypt

TERRAFORM_DIR = infra/terraform
ANSIBLE_DIR = infra/ansible
INVENTORY = $(ANSIBLE_DIR)/inventory/hosts.ini
PLAYBOOK = $(ANSIBLE_DIR)/playbooks/site.yml

help:
	@echo "Splitwise Infrastructure & Deployment Automation"
	@echo ""
	@echo "Usage:"
	@echo "  make init          Initialize Terraform providers and modules"
	@echo "  make plan          Run Terraform execution plan"
	@echo "  make apply         Provision AWS EC2 instances & generate Ansible inventory"
	@echo "  make configure     Run full Ansible playbook (common, app, monitor)"
	@echo "  make deploy        Deploy/update application code only (Node, Django, Frontend, Nginx)"
	@echo "  make destroy       Tear down all AWS infrastructure created by Terraform"
	@echo "  make lint          Validate Terraform and Ansible configurations syntax"
	@echo "  make vault-encrypt Encrypt Ansible vault secrets file"
	@echo "  make vault-decrypt Decrypt Ansible vault secrets file"

init:
	cd $(TERRAFORM_DIR) && terraform init

plan:
	cd $(TERRAFORM_DIR) && terraform plan

apply:
	cd $(TERRAFORM_DIR) && terraform apply -auto-approve

configure:
	@if [ ! -f $(INVENTORY) ]; then echo "Error: $(INVENTORY) not found. Run 'make apply' first."; exit 1; fi
	ansible-playbook -i $(INVENTORY) $(PLAYBOOK) --ask-vault-pass

deploy:
	@if [ ! -f $(INVENTORY) ]; then echo "Error: $(INVENTORY) not found. Run 'make apply' first."; exit 1; fi
	ansible-playbook -i $(INVENTORY) $(PLAYBOOK) --tags "node,django,frontend,nginx" --ask-vault-pass

destroy:
	cd $(TERRAFORM_DIR) && terraform destroy

lint:
	cd $(TERRAFORM_DIR) && terraform fmt -check && terraform validate
	ansible-playbook -i $(ANSIBLE_DIR)/inventory/hosts.ini.example $(PLAYBOOK) --syntax-check

vault-encrypt:
	ansible-vault encrypt $(ANSIBLE_DIR)/group_vars/all/vault.yml

vault-decrypt:
	ansible-vault decrypt $(ANSIBLE_DIR)/group_vars/all/vault.yml
