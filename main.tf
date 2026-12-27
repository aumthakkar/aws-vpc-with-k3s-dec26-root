module "aws_vpc_with_k3s" {
  source = "git::https://github.com/aumthakkar/aws-vpc-with-k3s-dec26-.git"

  vpc_cidr_block = "10.100.0.0/16"
  vpc_region     = "eu-north-1"

  name_prefix = "pht-dev"

  autocreate_public_subnet_cidr  = true
  autocreate_private_subnet_cidr = true

  public_subnet_count  = 2
  private_subnet_count = 2

  manual_public_subnet_cidr  = []
  manual_private_subnet_cidr = []

  ssh_access_ips = var.ssh_access_ips


  db_name = var.db_name

  db_engine         = "mysql"
  db_engine_version = "8.0.45"

  db_user     = var.db_user
  db_password = var.db_password

  db_instance_class = "db.t3.micro"
  db_storage        = 50


  lb_tg_health_check_interval = 30

  lb_target_port     = 8000
  lb_target_protocol = "HTTP"

  lb_tg_healthy_threshold   = 5
  lb_tg_unhealthy_threshold = 5

  lb_listener_port     = 80
  lb_listener_protocol = "HTTP"


  k3s_instance_count = 1
  k3s_instance_type  = "t4g.small"

  key_name = "mtckey"

  k3s_instance_volume_size = 10

}