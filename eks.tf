resource "aws_eks_cluster" "main" {
  name     = "${var.project_name}-cluster"
  role_arn = aws_iam_role.grp07_eks_role.arn 
  version  = "1.29" 

  vpc_config {
    
    subnet_ids = module.core_compute.public_subnet_ids
    security_group_ids = [module.core_compute.sg] 
    
    endpoint_public_access  = true
    endpoint_private_access = true
  }

  tags = { Name = "${var.project_name}-cluster" }
  depends_on = [
    aws_iam_role_policy_attachment.AmazonEKSClusterPolicy,
  ]
}



# NODE GROUP GÉRÉ EKS 



resource "aws_eks_node_group" "t2micro_nodes" {
  cluster_name    = aws_eks_cluster.main.name
  node_group_name = "${var.project_name}-ng"
  node_role_arn   = aws_iam_role.grp07_eks_role.arn
  
  subnet_ids      = module.core_compute.public_subnet_ids
  instance_types  = ["t3.micro"]                                                      # obligé d'utiliser T3.micro pour rester sur le free-tier 
  disk_size       = 20 

  scaling_config {
    desired_size = 3
    max_size     = 3
    min_size     = 3
  }
  
  tags = {
    "kubernetes.io/cluster/${aws_eks_cluster.main.name}" = "owned"
  }
  depends_on = [
    aws_iam_role_policy_attachment.eks_worker_node_policy,
    aws_iam_role_policy_attachment.eks_cni_policy,
     
  ]
}
