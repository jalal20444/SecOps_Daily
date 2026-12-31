resource "aws_instance" "web-1" {
    ami = "ami-0edd0480cb423ddb7"
    availability_zone = "ap-southeast-2a"
    instance_type = "t3.micro"
    key_name = "Dec-Sec"
    subnet_id                   = aws_subnet.subnet1-public.id
    vpc_security_group_ids      = [aws_security_group.allow_all.id]
    associate_public_ip_address = true	
    tags = {
        Name = "Server-1"
        Env = "Prod"
        Owner = "Jalal"
	CostCenter = "ABCD"
    }
    user_data = <<-EOF
    #!/bin/bash
       sudo apt-get update
       sudo apt-get install -y nginx
       echo "<h1>${var.env}-Server-1</h1>" | sudo tee /var/www/html/index.html
       sudo systemctl start nginx
       sudo systemctl enable nginx
     EOF
}

# resource "aws_instance" "web-1" {
#   ami                         = var.amis
#   availability_zone           = var.azs
#   instance_type               = var.instance_type
#   key_name                    = var.key_name
#   subnet_id                   = aws_subnet.Public-Subnet.id
#   vpc_security_group_ids      = [aws_security_group.allow_all.id]
#   associate_public_ip_address = true
#   tags = {
#     Name       = "Prod-Server"
#     Env        = "Prod"
#     Owner      = "Jalal"
#     CostCenter = "ABCD"
#   }
# }