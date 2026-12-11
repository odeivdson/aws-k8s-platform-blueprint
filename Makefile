.PHONY: local-up local-down tf-validate k8s-validate

local-up:
	chmod +x local/up.sh local/down.sh local/init-s3.sh && ./local/up.sh

local-down:
	./local/down.sh

tf-validate:
	cd infra/terraform && terraform init -backend=false && terraform fmt -check -recursive && terraform validate

k8s-validate:
	trivy config --severity HIGH,CRITICAL k8s/
