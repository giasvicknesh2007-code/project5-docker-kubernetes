resource "aws_eks_cluster" "project5" {
  name     = "project5-eks-cluster"
  role_arn = "arn:aws:iam::531210885636:role/Project5-EKS-Cluster-Role"
  version  = "1.35"

  vpc_config {
    subnet_ids              = aws_subnet.public[*].id
    endpoint_private_access = true
    endpoint_public_access  = true
    public_access_cidrs     = var.cluster_public_access_cidrs
  }

  tags = {
    Name    = "project5-eks-cluster"
    Project = "Project5-EKS"
  }
}

resource "aws_eks_node_group" "project5" {
  cluster_name    = aws_eks_cluster.project5.name
  node_group_name = "project5-worker-nodes"
  node_role_arn   = "arn:aws:iam::531210885636:role/Project5-EKS-Worker-Node-Role"
  subnet_ids      = aws_subnet.public[*].id

  instance_types = ["t3.small"]
  capacity_type  = "ON_DEMAND"
  disk_size      = 20

  scaling_config {
    desired_size = 1
    min_size     = 1
    max_size     = 1
  }

  tags = {
    Name    = "project5-worker"
    Project = "Project5-EKS"
  }
}
