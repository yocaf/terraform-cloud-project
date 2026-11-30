# Module load-balancer

Application Load Balancer, listener HTTP et Target Group avec health check. HTTPS nécessite un certificat ACM (limite connue).

## Entrées

| Nom | Description |
|---|---|
| `name_prefix` | Prefixe de nommage <projet>-<environnement> |
| `vpc_id` | ID du VPC |
| `subnet_ids` | Sous-reseaux publics |
| `security_group_id` | SG de l ALB |

## Sorties

| Nom | Description |
|---|---|
| `dns_name` | Nom DNS de l ALB |
| `target_group_arn` | ARN du Target Group |

## Exemple

Voir l'appel `module` correspondant dans `environments/dev/main.tf`.
