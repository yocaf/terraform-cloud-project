# Module network

VPC sur deux zones, 6 sous-réseaux, Internet Gateway, NAT Gateway et tables de routage.

## Entrées

| Nom | Description |
|---|---|
| `name_prefix` | Prefixe de nommage <projet>-<environnement> |
| `vpc_cidr` | Bloc CIDR du VPC |
| `public_subnet_cidrs` | CIDR des 2 sous-reseaux publics |
| `app_subnet_cidrs` | CIDR des 2 sous-reseaux applicatifs |
| `db_subnet_cidrs` | CIDR des 2 sous-reseaux base de donnees |

## Sorties

| Nom | Description |
|---|---|
| `vpc_id` | ID du VPC |
| `public_subnet_ids` | Sous-reseaux publics |
| `app_subnet_ids` | Sous-reseaux applicatifs |
| `db_subnet_ids` | Sous-reseaux base de donnees |
| `nat_gateway_id` | ID de la NAT Gateway |

## Exemple

Voir l'appel `module` correspondant dans `environments/dev/main.tf`.
