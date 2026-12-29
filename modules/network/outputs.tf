output "subnet_ids" {
  description = "기본 서브넷 ID 목록"
  value       = data.aws_subnets.default.ids
}

output "ecs_security_group_id" {
  description = "태스크 보안 그룹 ID"
  value       = aws_security_group.ecs.id
}

output "target_group_arn" {
  description = "ALB 대상 그룹 ARN"
  value       = aws_lb_target_group.this.arn

  # 리스너가 만들어진 뒤에 ECS 서비스를 만들도록 순서를 지정
  depends_on = [aws_lb_listener.http]
}

output "alb_dns_name" {
  description = "ALB DNS 이름"
  value       = aws_lb.this.dns_name
}
