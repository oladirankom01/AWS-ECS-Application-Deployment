
# Security group for the Application Load Balancer
resource "aws_security_group" "alb" {
  name        = "devops-challenge-alb-sg"
  description = "Security group for the public load balancer"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "devops-challenge-alb-sg"
  }
}

# Allow internet users to access the load balancer on port 80
resource "aws_vpc_security_group_ingress_rule" "alb_http" {
  security_group_id = aws_security_group.alb.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
}

# Allow the load balancer to send traffic out
resource "aws_vpc_security_group_egress_rule" "alb_outbound" {
  security_group_id = aws_security_group.alb.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

# Security group for frontend and backend ECS tasks
resource "aws_security_group" "ecs_tasks" {
  name        = "devops-challenge-ecs-sg"
  description = "Security group for ECS Fargate containers"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "devops-challenge-ecs-sg"
  }
}

# Allow the load balancer to reach the frontend on port 3000
resource "aws_vpc_security_group_ingress_rule" "ecs_frontend" {
  security_group_id            = aws_security_group.ecs_tasks.id
  referenced_security_group_id = aws_security_group.alb.id
  from_port                    = 3000
  to_port                      = 3000
  ip_protocol                  = "tcp"
}

# Allow the load balancer to reach the backend on port 8080
resource "aws_vpc_security_group_ingress_rule" "ecs_backend" {
  security_group_id            = aws_security_group.ecs_tasks.id
  referenced_security_group_id = aws_security_group.alb.id
  from_port                    = 8080
  to_port                      = 8080
  ip_protocol                  = "tcp"
}

# Allow ECS tasks to make outbound connections
resource "aws_vpc_security_group_egress_rule" "ecs_outbound" {
  security_group_id = aws_security_group.ecs_tasks.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
