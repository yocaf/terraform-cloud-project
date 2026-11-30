# Module database

RDS MySQL privé et chiffré, mot de passe géré par Secrets Manager. `skip_final_snapshot` est activé pour un lab jetable.

## Entrées

| Nom | Description |
|---|---|
| `name_prefix` | Prefixe de nommage <projet>-<environnement> |
| `subnet_ids` | Sous-reseaux prives DB |
| `security_group_id` | SG base de donnees |
| `instance_class` | Classe RDS |
| `multi_az` | Active le Multi-AZ |

## Sorties

| Nom | Description |
|---|---|
| `endpoint` | Endpoint prive RDS |

## Exemple

Voir l'appel `module` correspondant dans `environments/dev/main.tf`.
