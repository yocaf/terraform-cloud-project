# Module compute

Launch Template Amazon Linux 2023 (IMDSv2), Auto Scaling Group sur deux zones et politique CPU.

## Entrées

| Nom | Description |
|---|---|
| `name_prefix` | Prefixe de nommage <projet>-<environnement> |
| `subnet_ids` | Sous-reseaux applicatifs prives |
| `security_group_id` | SG applicatif |
| `instance_profile_name` | Profil IAM |
| `target_group_arn` | ARN du Target Group |
| `instance_type` | Type d instance |
| `min_size` | Nombre minimal d instances |
| `max_size` | Nombre maximal d instances |
| `tags` | Tags communs |

## Sorties

| Nom | Description |
|---|---|
| `asg_name` | Nom de l Auto Scaling Group |

## Exemple

Voir l'appel `module` correspondant dans `environments/dev/main.tf`.
