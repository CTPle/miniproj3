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

variable "task_family" {
  description = "태스크 정의 이름"
  type        = string
}

variable "task_cpu" {
  description = "태스크 CPU (256 = 0.25 vCPU)"
  type        = string
}

variable "task_memory" {
  description = "태스크 메모리 (MB)"
  type        = string
}

variable "container_name" {
  description = "컨테이너 이름. buildspec.yml의 CONTAINER_NAME과 같아야 함"
  type        = string
}

variable "repository_url" {
  description = "ECR 저장소 주소"
  type        = string
}

variable "container_port" {
  description = "컨테이너 포트"
  type        = number
}

variable "subnet_ids" {
  description = "태스크를 둘 서브넷 ID 목록"
  type        = list(string)
}

variable "security_group_id" {
  description = "태스크 보안 그룹 ID"
  type        = string
}

variable "target_group_arn" {
  description = "ALB 대상 그룹 ARN"
  type        = string
}
