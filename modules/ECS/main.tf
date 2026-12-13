resource "aws_ecs_cluster" "job-land-cluster" {
  name = "job-land-cluster"
}

resource "aws_ecs_task_definition" "storage-mysql" {
  family                   = "storage-mysql"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = "2048"
  memory                   = "4096"

  task_role_arn = var.task_role_arn
  execution_role_arn = var.execution_role_arn

  container_definitions = jsonencode([
    {
      name      = "storage-mysql-container"
      image     = var.image-mysql
      essential = true
      environment = [
        {
          name  = "MYSQL_CHARSET"
          value = "utf8mb4"
        },
        {
          name  = "MYSQL_COLLATION"
          value = "utf8mb4_general_ci"
        },
        {
          name  = "MYSQL_DATABASE"
          value = var.mysql_database
        },
        {
          name  = "MYSQL_ROOT_PASSWORD"
          value = var.mysql_root_password
        }
      ]
      portMappings = [
        {
          name         = "mysql"
          containerPort = 3306
          hostPort      = 3306
          protocol      = "tcp"
        }
      ]
    }
    
  ])

}

resource "aws_ecs_task_definition" "application-backend" {
  family                   = "application-backend"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = "2048"
  memory                   = "4096"

  task_role_arn = var.task_role_arn
  execution_role_arn = var.execution_role_arn


  container_definitions = jsonencode([
    {
      name      = "application-backend-container"
      image     = var.image-backend
      essential = true
      environment = [
        {
          name  = "CORS_ALLOWED_ORIGINS"
          value = var.cors_allowed_origins
        },
        {
          name  = "FOLDER.UPLOAD-FILE"
          value = var.folder_upload_file
        },
        {
          name  = "JOB.PASS-WORD.SOCIAL"
          value = var.job_pass_word_social
        },
        {
          name  = "JOB.UPLOAD-FILE.BASE-URI"
          value = var.job_upload_file_base_uri
        },
        {
          name  = "SPRING_DATASOURCE_PASSWORD"
          value = var.mysql_root_password
        },
        {
          name  = "SPRING_DATASOURCE_URL"
          value = var.job_datasource_url
        },
        {
          name  = "SPRING_DATASOURCE_USERNAME"
          value = var.job_datasource_username
        },
        {
          name  = "SPRING_JPA_HIBERNATE_DDL_AUTO"
          value = var.spring_jpa_hibernate_ddl_auto
        },
        {
          name  = "SPRING.MAIL.PASSWORD"
          value = var.mysql_mail_password
        },
        {
          name  = "SPRING.MAIL.USERNAME"
          value = var.mysql_mail_username
        }
      ]
      portMappings = [
        {
          name        = "backend"
          containerPort = 8080
          hostPort      = 8080
          protocol      = "tcp"
          appProtocol    = "http"
        }
      ]
    }
    
  ])

}

resource "aws_ecs_task_definition" "frontend-admin-service" {
  family                   = "frontend-admin-service"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = "2048"
  memory                   = "4096"

  task_role_arn = var.task_role_arn
  execution_role_arn = var.execution_role_arn

  container_definitions = jsonencode([
    {
      name      = "frontend-admin-container"
      image     = var.image-frontend-admin
      essential = true
      environment = [
        {
          name  = "BACKEND_URL"
          value = var.backend_url
        },
        {
          name  = "NEXTJS_URL"
          value = var.nextjs_url
        }
      ]
      portMappings = [
        {
          name          = "admin"
          containerPort = 80
          hostPort      = 80
          protocol      = "tcp"
          appProtocol    = "http"
        }
      ]
    }
    
  ])

}

resource "aws_ecs_task_definition" "frontend-jobland" {
  family                   = "frontend-jobland"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = "2048"
  memory                   = "4096"

  task_role_arn = var.task_role_arn
  execution_role_arn = var.execution_role_arn

  container_definitions = jsonencode([
    {
      name      = "frontend-jobland-container"
      image     = var.image-frontend-jobland
      essential = true
      environment = [
        {
          name  = "HOSTNAME"
          value = var.hostname
        },
        {
          name  = "NEXT_PUBLIC_BACKEND_URL"
          value = var.backend_url
        },
        {
          name  = "NEXT_PUBLIC_FE_EMPLOYEE"
          value = var.next_public_fe_employee
        }
      ]
      portMappings = [
        {
          name          = "jobland"
          containerPort = 3000
          hostPort      = 3000
          protocol      = "tcp"
          appProtocol    = "http"
        }
      ]
    }
    
  ])

}

resource "aws_service_discovery_http_namespace" "job-land" {
  name        = "job-land"
  description = "Service discovery for job-land"
}

resource "aws_ecs_service" "storage-mysql-service" {
  name            = "storage-mysql-service"
  cluster         = aws_ecs_cluster.job-land-cluster.id
  task_definition = aws_ecs_task_definition.storage-mysql.arn
  desired_count   = 1
  launch_type     = "FARGATE"

  network_configuration {
    subnets         = var.subnet_public_ids
    security_groups = var.security_group_storage_ids
    assign_public_ip = true
  }

  service_connect_configuration {
    enabled = true
    namespace = aws_service_discovery_http_namespace.job-land.arn

    service {
      port_name = "mysql"
      discovery_name = "storage-mysql-service"

      client_alias {
        port = 3306
        dns_name = "storage-mysql-service"
      }
    }
  }

  depends_on = [
    aws_ecs_task_definition.storage-mysql
  ]
}

resource "aws_ecs_service" "application-backend-service" {
  name            = "application-backend-service"
  cluster         = aws_ecs_cluster.job-land-cluster.id
  task_definition = aws_ecs_task_definition.application-backend.arn
  desired_count   = 1
  launch_type     = "FARGATE"

  network_configuration {
    subnets         = var.subnet_private_ids
    security_groups = var.security_group_backend_ids
    assign_public_ip = true
  }

  service_connect_configuration {
    enabled = true
    namespace = aws_service_discovery_http_namespace.job-land.arn

    service {
      port_name = "backend"
      discovery_name = "application-backend-service"

      client_alias {
        port = 8080
        dns_name = "application-backend-service"
      }
    }
  }

  lifecycle {
    ignore_changes = [
      task_definition
    ]
  }

  depends_on = [
    aws_ecs_task_definition.application-backend, aws_ecs_service.storage-mysql-service
  ]
}

resource "aws_ecs_service" "frontend-admin-service" {
  name            = "frontend-admin-service"
  cluster         = aws_ecs_cluster.job-land-cluster.id
  task_definition = aws_ecs_task_definition.frontend-admin-service.arn
  desired_count   = 1
  launch_type     = "FARGATE"

  network_configuration {
    subnets         = var.subnet_public_ids
    security_groups = var.security_group_frontend_ids
    assign_public_ip = true
  }

  service_connect_configuration {
    enabled = true
    namespace = aws_service_discovery_http_namespace.job-land.arn

    service {
      port_name = "admin"
      discovery_name = "frontend-admin-service"

      client_alias {
        port = 80
        dns_name = "frontend-admin-service"
      }
    }
  }

  load_balancer {
    target_group_arn = var.target_group_arn_frontend_admin
    container_name = "frontend-admin-container"
    container_port = 80
  }

  lifecycle {
    ignore_changes = [
      task_definition
    ]
  }

  depends_on = [
    aws_ecs_task_definition.frontend-admin-service, aws_ecs_service.application-backend-service
  ]
  
}

resource "aws_ecs_service" "frontend-jobland-service" {
  name            = "frontend-jobland-service"
  cluster         = aws_ecs_cluster.job-land-cluster.id
  task_definition = aws_ecs_task_definition.frontend-jobland.arn
  desired_count   = 1
  launch_type     = "FARGATE"

  network_configuration {
    subnets         = var.subnet_public_ids
    security_groups = var.security_group_frontend_ids
    assign_public_ip = true
  }

  service_connect_configuration {
    enabled = true
    namespace = aws_service_discovery_http_namespace.job-land.arn

    service {
      port_name = "jobland"
      discovery_name = "frontend-jobland-service"

      client_alias {
        port = 3000
        dns_name = "frontend-jobland-service"
      }
    }
  }

  load_balancer {
    target_group_arn = var.target_group_arn_frontend
    container_name = "frontend-jobland-container"
    container_port = 3000
  }

  lifecycle {
    ignore_changes = [
      task_definition
    ]
  }

  depends_on = [
    aws_ecs_task_definition.frontend-jobland, aws_ecs_service.application-backend-service
  ]
  
}