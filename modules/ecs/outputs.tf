output "cluster_arn" {
  description = "ECS 클러스터 ARN"
  value       = aws_ecs_cluster.this.arn
}

output "cluster_name" {
  description = "ECS 클러스터 이름"
  value       = aws_ecs_cluster.this.name
}

output "service_arn" {
  description = "ECS 서비스 ARN"
  value       = aws_ecs_service.this.id
}

output "service_name" {
  description = "ECS 서비스 이름"
  value       = aws_ecs_service.this.name
}

output "execution_role_arn" {
  description = "태스크 실행 역할 ARN"
  value       = aws_iam_role.ecs_execution.arn
}
