# Infrastructure (LXD, Swarm, HAProxy, nginx + ModSecurity)

## Organisation
- `main.tf`, `locals.tf`, `providers.tf`: racine Terraform
- `modules/network` : un pont LXD (utilisé 2 fois)
- `modules/lxd-instances` : un groupe de conteneurs (haproxy, lb, swarm)
- `cloud-init/` : configuration au premier démarrage
- `ansible/site.yml` : enchaîne les rôles
- `ansible/inventory/` : machines et variables (`group_vars`)
- `ansible/roles/` : common, docker_check, swarm, wordpress_stack, modsecurity, nginx_lb, haproxy, keepalived

## Utilisation
    terraform init && terraform plan && terraform apply
    cd ansible && ansible-playbook site.yml

