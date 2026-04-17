ifneq (,$(wildcard .env))
    include .env
    export
endif

ENVS := recette integration preprod prod
ENV  ?= recette

CONFIG_DIR := config/$(ENV)

ENV_UPPER := $(shell echo $(ENV) | tr a-z A-Z)
BUCKET    := $(TF_STATE_BUCKET_$(ENV_UPPER))
STATE_KEY := $(ENV)/terraform.tfstate

export TF_DATA_DIR := .terraform-$(ENV)

PLAN_FILE := $(TF_DATA_DIR)/tfplan

.PHONY: help check-env check-bucket init plan apply apply-auto destroy fmt validate clean $(ENVS)

help:
	@echo "Usage : make <target> ENV=<env>"
	@echo ""
	@echo "Environnements : $(ENVS)"
	@echo ""
	@echo "Targets :"
	@echo "  init       Initialise le backend (bucket par env) et les providers"
	@echo "  plan       Génère le plan → \$$TF_DATA_DIR/tfplan"
	@echo "  apply      Applique le plan produit par 'make plan'"
	@echo "  apply-auto Apply direct, -auto-approve"
	@echo "  destroy    Détruit l'infrastructure de ENV"
	@echo "  fmt        tofu fmt -recursive"
	@echo "  validate   tofu validate"
	@echo "  clean      Supprime tous les caches .terraform-*"

check-env:
	@test -d "$(CONFIG_DIR)" || { \
		echo "❌ Environnement inconnu : '$(ENV)'. Disponibles : $(ENVS)"; \
		exit 1; \
	}

check-bucket:
	@test -n "$(BUCKET)" || { \
		echo "❌ Variable TF_STATE_BUCKET_$(ENV_UPPER) non définie (voir .env / .env.example)"; \
		exit 1; \
	}

init: check-env check-bucket
	@echo "==> init ENV=$(ENV)  bucket=$(BUCKET)  key=$(STATE_KEY)"
	tofu init -reconfigure -upgrade \
		-backend-config="bucket=$(BUCKET)" \
		-backend-config="key=$(STATE_KEY)"

plan: check-env
	@echo "==> plan ENV=$(ENV)"
	tofu plan -var env=$(ENV) -out=$(PLAN_FILE)

apply: check-env
	@echo "==> apply ENV=$(ENV)"
	tofu apply $(PLAN_FILE)

apply-auto: check-env
	@echo "==> apply -auto-approve ENV=$(ENV)"
	tofu apply -auto-approve -var env=$(ENV)

destroy: check-env
	@echo "==> destroy ENV=$(ENV)"
	tofu destroy -var env=$(ENV)

fmt:
	@echo "==> fmt"
	tofu fmt -recursive .

validate: check-env
	@echo "==> validate ENV=$(ENV)"
	tofu validate

clean:
	@echo "==> clean caches .terraform-*"
	rm -rf .terraform-*

$(ENVS):
	$(MAKE) init ENV=$@
	$(MAKE) plan ENV=$@
