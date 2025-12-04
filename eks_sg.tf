resource "aws_security_group_rule" "grp07-eks-sg-http" {
  type        = "ingress"
  from_port   = 80
  to_port     = 80
  protocol    = "tcp"
  cidr_blocks   = ["0.0.0.0/0"]
  description   = "allow port 80"
  security_group_id = aws_eks_cluster.main.vpc_config[0].cluster_security_group_id

  depends_on = [
    aws_eks_node_group.t2micro_nodes
  ]
}

resource "aws_security_group_rule" "grp07-eks-sg-https" {
  type        = "ingress"
  from_port   = 443
  to_port     = 443
  protocol    = "tcp"
  cidr_blocks   = ["0.0.0.0/0"]
  description   = "allow port 443"
  security_group_id = aws_eks_cluster.main.vpc_config[0].cluster_security_group_id

  depends_on = [
    aws_eks_node_group.t2micro_nodes
  ]
}

resource "aws_security_group_rule" "grp07-eks-sg-nodeport" {
  type       = "ingress"
  from_port  = 30080
  to_port    = 30080
  protocol      = "tcp"
  cidr_blocks   = ["0.0.0.0/0"]
  description   = "allow port TCP 30080 for nodeport"
  security_group_id = aws_eks_cluster.main.vpc_config[0].cluster_security_group_id

  depends_on = [
    aws_eks_node_group.t2micro_nodes
  ]
}

