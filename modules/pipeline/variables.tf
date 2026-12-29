variable "name" {
  description = "이름 앞에 붙일 이름"
  type        = string
}

variable "region" {
  description = "AWS 리전"
  type        = string
}

variable "log_retention_days" {
  description = "로그 보관 일수"
  type        = number
}

variable "repository_arn" {
  description = "ECR 저장소 ARN"
  type        = string
}

variable "service_arn" {
  description = "배포할 ECS 서비스 ARN"
  type        = string
}

variable "cluster_arn" {
  description = "ECS 클러스터 ARN"
  type        = string
}

variable "task_family" {
  description = "태스크 정의 이름"
  type        = string
}

variable "cluster_name" {
  description = "ECS 클러스터 이름"
  type        = string
}

variable "execution_role_arn" {
  description = "태스크 실행 역할 ARN"
  type        = string
}

variable "github_branch" {
  description = "push하면 파이프라인이 실행되는 브랜치"
  type        = string
}

variable "github_repository" {
  description = "소스 저장소. owner/name 형식"
  type        = string
}

variable "service_name" {
  description = "배포할 ECS 서비스 이름"
  type        = string
}
