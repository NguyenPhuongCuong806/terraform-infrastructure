output "target_group_arn_frontend" {
  value = aws_lb_target_group.application-jobland.arn
}

output "target_group_arn_frontend_admin" {
  value = aws_lb_target_group.application-jobland-admin.arn
}