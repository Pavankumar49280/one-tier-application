resource "aws_eks_cluster" "one_tier_eks" {
  role_arn = aws_iam_role.eks_cluster_role.arn
  name     = "one-tier-eks"
  vpc_config {
    subnet_ids = [
      aws_subnet.mysubnet.id,
      aws_subnet.my_subnet2.id
    ]

    endpoint_private_access = true
    endpoint_public_access  = true
    public_access_cidrs     = [var.admin_cidr]
  }

  depends_on = [
    aws_iam_role_policy_attachment.eks_role_policy_attachment
  ]
}

resource "aws_eks_node_group" "one_tier_node_group" {
  cluster_name    = aws_eks_cluster.one_tier_eks.name
  node_group_name = "one-tier-node-group"
  node_role_arn   = aws_iam_role.ec2_node_role.arn
  subnet_ids      = [aws_subnet.mysubnet.id, aws_subnet.my_subnet2.id]

  instance_types = ["t2.micro"]
  scaling_config {
    desired_size = 1
    max_size     = 2
    min_size     = 1
  }
  depends_on = [
    aws_iam_role_policy_attachment.ec2_node_policy_attachment1,
    aws_iam_role_policy_attachment.ec2_node_policy_attachment2,
    aws_iam_role_policy_attachment.ec2_node_policy_attachment3
  ]
}