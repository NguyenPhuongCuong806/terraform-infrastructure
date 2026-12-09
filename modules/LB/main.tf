resource "aws_lb" "application-jobland" {
  name               = "application-jobland-lb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = var.security_group_ids
  subnets            = var.subnet_ids

  enable_deletion_protection = false

  tags = {
    Name = "application-jobland-lb"
  }
}

resource "aws_lb_target_group" "application-jobland-admin" {
  name     = "application-jobland-admin-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id
  target_type = "ip"

  health_check {
    path                = "/"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
    matcher             = "200-299"
  }

  tags = {
    Name = "application-jobland-admin-tg"
  }
}

resource "aws_lb_target_group" "application-jobland" {
  name     = "application-jobland-api-tg"
  port     = 3000
  protocol = "HTTP"
  vpc_id   = var.vpc_id
  target_type = "ip"

  health_check {
    path                = "/en"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
    matcher             = "200-299"
  }

  tags = {
    Name = "application-jobland-api-tg"
  }
  
}

resource "aws_lb_listener" "application-jobland" {
  load_balancer_arn = aws_lb.application-jobland.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.application-jobland.arn
  }
}

resource "aws_lb_listener_rule" "application-jobland-admin" {
  listener_arn = aws_lb_listener.application-jobland.arn
  priority     = 1

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.application-jobland-admin.arn
  }

  condition {
    host_header {
      values = [var.admin_domain_name]
    }
  }
}

resource "aws_lb_listener_rule" "application-jobland" {
  listener_arn = aws_lb_listener.application-jobland.arn
  priority     = 2

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.application-jobland.arn
  }

  condition {
    host_header {
      values = [var.domain_name]
    }
  }
  
}