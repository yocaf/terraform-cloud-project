# Plateforme Cloud AWS avec Terraform et CI/CD

VPC sur 2 zones, ALB, Auto Scaling Group, RDS MySQL privé, S3 et état distant.

`Internet -> ALB (public) -> EC2/ASG (privé) -> RDS (privé)`

## Prérequis
Ubuntu, `bash scripts/install-ubuntu.sh`, un AWS Academy Learner Lab démarré.

## Authentification
Dans le lab : **AWS Details > AWS CLI > Show**, puis coller le bloc dans `~/.aws/credentials`.
Vérifier avec `aws sts get-caller-identity`. Les identifiants expirent avec la session.

## Déploiement
```bash
# 1. Bucket d'état (une seule fois)
bash scripts/bootstrap-state.sh
export BUCKET=cloud5-tfstate-$(aws sts get-caller-identity --query Account --output text)

# 2. Environnement dev
cd environments/dev
terraform init -backend-config="bucket=$BUCKET"
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

## Destruction
```bash
terraform destroy   # dans environments/dev
```
Le bucket d'état est conservé tant que des environnements existent.

## CI/CD
- Secrets GitHub : `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_SESSION_TOKEN` (à renouveler à chaque session).
- Variable GitHub : `TF_STATE_BUCKET`.
- Environnements GitHub `test` et `prod` : activer *Required reviewers* et limiter à `main`.
- Pull Request : fmt, init, validate, plan pour dev, test et prod.
- Apply : *Run workflow* sur `main` avec `apply` coché.

## Modules, variables et sorties
Modules : network, security, load-balancer, compute, database, storage (README dans chacun).
Variables : `environments/<env>/variables.tf`. Sorties : `alb_url`, `asg_name`, `db_endpoint`, `assets_bucket`.

## Coûts
Facturés : NAT Gateway, ALB, EC2, volumes EBS, RDS, IP publiques, Secrets Manager, S3. Détruire après la démonstration.

## Limites connues
- AWS Academy refuse la lecture Object Lock : les buckets sont créés avec l'AWS CLI.
- AWS Academy : pas de création de rôles IAM ni d'OIDC ; `LabInstanceProfile` est réutilisé et ses permissions sont plus larges que le moindre privilège.
- HTTP uniquement (le port 443 est ouvert, mais sans listener faute de certificat).
- Une seule NAT Gateway ; RDS Multi-AZ en prod seulement.

## Dépannage
- `ExpiredToken` : recopier les identifiants du lab.
- Cibles `Unhealthy` : attendre 3 à 5 minutes, puis vérifier la route NAT et le user_data.
- Erreur `use_lockfile` : Terraform 1.11 ou plus requis.

