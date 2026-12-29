output "alb_dns_name" {
  description = "ALB DNS 이름. http://<이 값> 으로 접속한다."
  value       = module.network.alb_dns_name
}

output "ecr_repository_url" {
  description = "ECR 저장소 URI. buildspec이 푸시하는 myecr 주소"
  value       = module.ecr.repository_url
}

output "ecs_cluster_name" {
  description = "ECS 클러스터 이름"
  value       = module.ecs.cluster_name
}

output "ecs_service_name" {
  description = "ECS 서비스 이름"
  value       = module.ecs.service_name
}

output "codepipeline_name" {
  description = "CodePipeline 이름"
  value       = module.pipeline.pipeline_name
}

output "codebuild_project_name" {
  description = "CodeBuild 프로젝트 이름"
  value       = module.pipeline.build_project_name
}

output "artifact_bucket_name" {
  description = "파이프라인 아티팩트 버킷"
  value       = module.pipeline.artifact_bucket_name
}

output "github_connection_arn" {
  description = "GitHub CodeConnections ARN. 콘솔에서 Pending 연결을 Available로 승인해야 Source 단계가 동작한다."
  value       = module.pipeline.connection_arn
}

output "github_connection_status" {
  description = "연결 상태. apply 직후에는 PENDING이다."
  value       = module.pipeline.connection_status
}
