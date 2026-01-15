resource "aws_ecs_task_definition" "this" {
  family                   = var.task_definition_family
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = var.cpu
  memory                   = var.memory

  execution_role_arn = aws_iam_role.ecs_exec.arn
  task_role_arn      = aws_iam_role.ecs_task_role.arn   # 🔐 ADDED

  container_definitions = jsonencode([{
    name  = var.project_name
    image = "${aws_ecr_repository.this.repository_url}:latest"

    portMappings = [{
      containerPort = var.container_port
    }]

    # 🔐 SECRETS INJECTION
    secrets = [
      for key, secret in aws_secretsmanager_secret.this : {
        name      = key
        valueFrom = secret.arn
      }
    ]

    logConfiguration = {
      logDriver = "awslogs"
      options = {
        awslogs-group         = aws_cloudwatch_log_group.ecs.name
        awslogs-region        = var.aws_region
        awslogs-stream-prefix = "ecs"
      }
    }
  }])
}
