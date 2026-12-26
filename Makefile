.PHONY: help bootstrap dev-plan dev-apply connect port-forward chaos destroy

help:
	@echo "Available commands:"
	@echo "  make bootstrap     - Init & apply Terraform S3/DynamoDB backend"
	@echo "  make dev-plan      - Terraform plan for dev environment"
	@echo "  make dev-apply     - Terraform apply for dev environment"
	@echo "  make connect       - Update kubeconfig for EKS"
	@echo "  make port-forward  - Open Grafana & ArgoCD locally"
	@echo "  make chaos         - Run k6 load test"
	@echo "  make destroy       - Safely destroy AWS resources"

bootstrap:
	cd terraform/00-backend-bootstrap && terraform init && terraform apply

dev-plan:
	cd terraform/envs/dev && terraform init && terraform plan

dev-apply:
	cd terraform/envs/dev && terraform apply

connect:
	bash scripts/02-connect-eks.sh

port-forward:
	bash scripts/03-port-forward-uis.sh

chaos:
	k6 run chaos-and-testing/load-test/k6-stress-test.js

destroy:
	bash scripts/99-safe-destroy.sh
