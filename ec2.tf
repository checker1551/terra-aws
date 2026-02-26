resource "aws_instance" "nginx" {
    ami = "ami-051a31ab2f4d498f5"
    instance_type = "t3.micro"

    security_groups = [ aws_security_group.nginx-sg.id ]
    subnet_id = aws_subnet.public_subnet.id
    key_name = "prac-key"

    user_data = <<-EOF
            #!/bin/bash
            sudo yum update -y
            sudo yum install nginx -y
            sudo systemctl start nginx
            
            EOF

    tags = {
        Name= "nginx"
    }
}