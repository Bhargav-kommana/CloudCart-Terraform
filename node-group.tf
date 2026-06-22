resource "aws_eks_node_group" "cloudcart_nodes" {

  cluster_name    = aws_eks_cluster.cloudcart_eks.name

  node_group_name = "CloudCart-NodeGroup"

  node_role_arn   = aws_iam_role.eks_node_role.arn

  subnet_ids = [

    aws_subnet.private_subnet_1.id,

    aws_subnet.private_subnet_2.id

  ]

  instance_types = ["t3.micro"]

  capacity_type = "ON_DEMAND"

  scaling_config {

    desired_size = 2

    max_size = 3

    min_size = 2

  }

  depends_on = [

    aws_iam_role_policy_attachment.worker_node_policy,

    aws_iam_role_policy_attachment.ecr_policy,

    aws_iam_role_policy_attachment.cni_policy

  ]

  tags = {

    Name = "CloudCart-NodeGroup"

  }

}