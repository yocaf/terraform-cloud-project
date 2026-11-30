# Module security

Security Groups chaînés ALB → App → DB (aucun port SSH) et profil IAM des instances.

## Entrées

| Nom | Description |
|---|---|
| `name_prefix` | Prefixe de nommage <projet>-<environnement> |
| `vpc_id` | ID du VPC |
| `instance_profile_name` | Profil IAM existant pour les instances |

## Sorties

| Nom | Description |
|---|---|
| `alb_sg_id` | SG de l ALB |
| `app_sg_id` | SG applicatif |
| `db_sg_id` | SG base de donnees |
| `instance_profile_name` | Profil IAM des instances |

## Exemple

Voir l'appel `module` correspondant dans `environments/dev/main.tf`.
