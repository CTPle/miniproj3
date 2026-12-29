terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project = "minipro3"
    }
  }
}

# buildspec.yml과 맞춰야 하는 이름과, 여러 모듈이 함께 쓰는 값
locals {
  name               = "minipro3"
  container_name     = "myweb"
  container_port     = 80
  task_family        = "minipro3-task"
  log_retention_days = 7
}

# 1) 네트워크: 보안 그룹, ALB, 대상 그룹, 리스너
module "network" {
  source = "./modules/network"

  name           = local.name
  container_port = local.container_port
}

# 2) 이미지 저장소
module "ecr" {
  source = "./modules/ecr"

  repository_name = "myecr"
}

# 3) 컨테이너 실행: 클러스터, 태스크 정의, 서비스
module "ecs" {
  source = "./modules/ecs"

  name               = local.name
  region             = var.aws_region
  log_retention_days = local.log_retention_days
  repository_arn     = module.ecr.repository_arn
  task_family        = local.task_family
  task_cpu           = "256"
  task_memory        = "512"
  container_name     = local.container_name
  repository_url     = module.ecr.repository_url
  container_port     = local.container_port
  subnet_ids         = module.network.subnet_ids
  security_group_id  = module.network.ecs_security_group_id
  target_group_arn   = module.network.target_group_arn
}

# 4) CI/CD: GitHub 연결, CodeBuild, CodePipeline
module "pipeline" {
  source = "./modules/pipeline"

  name               = local.name
  region             = var.aws_region
  log_retention_days = local.log_retention_days
  repository_arn     = module.ecr.repository_arn
  service_arn        = module.ecs.service_arn
  cluster_arn        = module.ecs.cluster_arn
  task_family        = local.task_family
  cluster_name       = module.ecs.cluster_name
  execution_role_arn = module.ecs.execution_role_arn
  github_branch      = var.github_branch
  github_repository  = var.github_repository
  service_name       = module.ecs.service_name
}
