resource "tls_private_key" "my_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "my_key" {
  key_name   = "terraform-key"
  public_key = tls_private_key.my_key.public_key_openssh
}

resource "local_file" "my_key_file" {
  content  = tls_private_key.my_key.private_key_pem
  filename = "terraform-key.pem"
}
resource "aws_instance" "my_ec2" {
  ami           = "ami-0b6c6ebed2801a5cb"
  instance_type = "t3.medium"
  key_name = aws_key_pair.my_key.key_name

  subnet_id              = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.main_sg.id]

  associate_public_ip_address = true
  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  tags = {
    Name = "ai-self-healing-ec2"
  }
}
resource "aws_instance" "my_ec2_2" {
  ami           = "ami-0b6c6ebed2801a5cb"
  instance_type = "t3.micro"
  key_name      = aws_key_pair.my_key.key_name

  subnet_id              = aws_subnet.public_subnet.id
  vpc_security_group_ids = [aws_security_group.main_sg.id]

  associate_public_ip_address = true

  tags = {
    Name = "ai-self-healing-ec2-2m"
  }


  user_data = <<-EOF
#cloud-config
runcmd:
  - apt update -y
  - apt install -y docker.io
  - systemctl start docker
  - systemctl enable docker
  - usermod -aG docker ubuntu

  - apt install -y fontconfig openjdk-17-jdk

  - mkdir -p /etc/apt/keyrings
  - wget -O /etc/apt/keyrings/jenkins-keyring.asc https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key

  - echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" > /etc/apt/sources.list.d/jenkins.list

  - apt update -y
  - apt install -y jenkins

  - systemctl start jenkins
  - systemctl enable jenkins

  - usermod -aG docker jenkins
  - systemctl restart jenkins
EOF
}
output "ec2_public_ips" {
  value = [
    aws_instance.my_ec2.public_ip,
    aws_instance.my_ec2_2.public_ip
  ]
}
resource "aws_eip" "ec2_2_eip" {
  instance = aws_instance.my_ec2_2.id
  domain   = "vpc"

  tags = {
    Name = "ec2-2-elastic-ip"
  }
}

output "ec2_2_elastic_ip" {
  value = aws_eip.ec2_2_eip.public_ip
}

