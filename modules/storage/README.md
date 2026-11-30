# Module storage

Bucket S3 privé, chiffré, versionné, avec règle de cycle de vie.

## Entrées

| Nom | Description |
|---|---|
| `name_prefix` | Prefixe de nommage <projet>-<environnement> |

## Sorties

| Nom | Description |
|---|---|
| `bucket_name` | Nom du bucket |

## Exemple

Voir l'appel `module` correspondant dans `environments/dev/main.tf`.

## Contrainte AWS Academy

Le bucket est créé et supprimé avec l'AWS CLI (`terraform_data`) car une SCP refuse la lecture Object Lock. La suppression échoue si le bucket contient des objets.
