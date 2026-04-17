# hub-spokes

Hub & spoke Scaleway avec OpenTofu — single root module, une configuration YAML par environnement.

## Prérequis

- OpenTofu ≥ 1.7
- `make`
- Un bucket Scaleway Object Storage **par environnement** (créé manuellement en amont, en `fr-par`), ex :
  - `hub-spokes-tfstate-recette`
  - `hub-spokes-tfstate-integration`
  - `hub-spokes-tfstate-preprod`
  - `hub-spokes-tfstate-prod`

## Configuration

1. `cp .env.example .env` puis renseigner les credentials et les **noms de buckets de state** pour chaque env (`TF_STATE_BUCKET_RECETTE`, …). Le Makefile charge `.env` automatiquement.
2. Renseigner `organization_id` dans chaque `config/<env>/hub.yaml`.

## Usage

```sh
make init  ENV=recette
make plan  ENV=recette
make apply ENV=recette
```

Envs disponibles : `recette`, `integration`, `preprod`, `prod`.
Autres cibles : `destroy`, `apply-auto`, `fmt`, `validate`, `clean`, `help`.

Le state est découpé par env : chaque `make init ENV=<env>` pointe sur `TF_STATE_BUCKET_<ENV>` avec la clé `<env>/terraform.tfstate`.

## Ajouter un spoke

Déposer un fichier `config/<env>/spokes/spokeN.yaml` avec un champ `name` unique, puis `make plan ENV=<env>`.

## Ajouter un groupe IAM

Ajouter une entrée dans `iam.groups` du YAML (hub ou spoke) avec les `permission_set_names` Scaleway voulus.
