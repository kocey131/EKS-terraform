# EKS-deploy-terraform


SSH keypair à créer avec : ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa_projet -N ""

### Pour récuperer le kubeconfig 
aws eks update-kubeconfig --region eu-west-3 --name EKS-terraform-grp07-cluster

### Pour déployer ngnix et tester

kubectl apply -f deployment.yaml
