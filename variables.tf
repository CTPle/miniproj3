variable "aws_region" {
  description = "AWS 리전"
  type        = string
  default     = "ap-northeast-2"
}

variable "github_repository" {
  description = "CodePipeline 소스 저장소. owner/name 형식"
  type        = string
  default     = "CTPle/myrepo"

  validation {
    condition     = can(regex("^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$", var.github_repository))
    error_message = "github_repository는 owner/name 형식이어야 합니다."
  }
}

variable "github_branch" {
  description = "푸시하면 파이프라인이 실행되는 브랜치"
  type        = string
  default     = "main"

  validation {
    condition     = length(var.github_branch) > 0
    error_message = "github_branch를 비울 수 없습니다."
  }
}
