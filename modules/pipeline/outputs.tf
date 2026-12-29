output "pipeline_name" {
  description = "CodePipeline 이름"
  value       = aws_codepipeline.this.name
}

output "build_project_name" {
  description = "CodeBuild 프로젝트 이름"
  value       = aws_codebuild_project.this.name
}

output "artifact_bucket_name" {
  description = "파이프라인 아티팩트 버킷"
  value       = aws_s3_bucket.pipeline.bucket
}

output "connection_arn" {
  description = "GitHub 연결 ARN"
  value       = aws_codeconnections_connection.github.arn
}

output "connection_status" {
  description = "GitHub 연결 상태"
  value       = aws_codeconnections_connection.github.connection_status
}
