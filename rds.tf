resource "aws_db_subnet_group" "db_subnet_group" {
    name = "db-subnet-group"
    subnet_ids = [module.vpc.private_subnet_a_id, module.vpc.private_subnet_b_id]
}

resource "aws_db_instance" "mysql" {
    identifier  = "mysql-instance"
    allocated_storage = 20
    engine = "mysql"
    engine_version = "8.0"
    instance_class = "db.t3.micro"
    username = "admin"
    password = "Nhande9v"
    db_subnet_group_name = aws_db_subnet_group.db_subnet_group.name
    vpc_security_group_ids = [module.security.db_sg_id]
    publicly_accessible = false
    skip_final_snapshot = true
}