
locals {
  eks_addons = [
    "vpc-cni",  # Donner les pods des IPs
    "coredns",  # Permettre les pods de communiquer entre eux
    "kube-proxy",  # Gérer le routage réseau des pods
  ]
}

resource "aws_eks_addon" "addons" {
  for_each = toset(local.eks_addons)
  
  
  cluster_name = aws_eks_cluster.main.name
  addon_name = each.value
  
  resolve_conflicts_on_create = "OVERWRITE"  # Pour éviter les conflits de version
  
  depends_on = [
    aws_eks_node_group.t2micro_nodes
  ]
}
