resource "aws_eks_cluster" "cloudcart_eks" {

  name     = "CloudCart-EKS"

  role_arn = aws_iam_role.eks_cluster_role.arn

  version = "1.33"

  vpc_config {

    subnet_ids = [

      aws_subnet.private_subnet_1.id,

      aws_subnet.private_subnet_2.id,

      aws_subnet.public_subnet_1.id,

      aws_subnet.public_subnet_2.id

    ]

    endpoint_private_access = true

    endpoint_public_access = true

  }

  depends_on = [

    aws_iam_role_policy_attachment.eks_cluster_policy

  ]

  tags = {

    Name = "CloudCart-EKS"

  }

}