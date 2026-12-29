output "repository_arn" {
  description = "ECR 저장소 ARN"
  value       = aws_ecr_repository.this.arn
}

output "repository_url" {
  description = "ECR 저장소 주소"
  value       = aws_ecr_repository.this.repository_url
}
