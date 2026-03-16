module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"

  cluster_name    = "event-flow-cluster"
  cluster_version = "1.29"

  vpc_id     = data.aws_vpc.default.id
  subnet_ids = data.aws_subnets.default.ids

  enable_irsa = true

  eks_managed_node_groups = {
    event_flow_nodes = {

      desired_size = 1
      max_size     = 2
      min_size     = 1

      instance_types = ["t3.medium"]
      capacity_type  = "ON_DEMAND"

      disk_size = 20
    }
  }

  tags = {
    Project = "event-flow"
  }
}