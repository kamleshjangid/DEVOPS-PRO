provider "aws" {
  region = "us-west-2"
}

module "eks" {
  source          = "terraform-aws-modules/eks/aws"
  cluster_name    = "ecom-eks"
  cluster_version = "1.29"
  subnets         = ["subnet-abc", "subnet-def"]
  vpc_id          = "vpc-123"
  manage_aws_auth = true
  node_groups = {
    ecom-ng = {
      desired_capacity = 3
      max_capacity     = 5
      min_capacity     = 1
      instance_type    = "t3.medium"
    }
  }
}

module "prometheus" {
  source = "github.com/terraform-aws-modules/terraform-aws-prometheus"
  workspace = "monitoring"
  cluster_id = module.eks.cluster_id
}

resource "kubernetes_namespace" "monitoring" {
  metadata {
    name = "monitoring"
  }
}