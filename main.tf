resource "aws_security_group" "minikube_sg" {

  name        = "minikube_sg"
  description = "Allow SSH and Kubernetes access"


  ingress {
    description = "SSH"

    from_port = 22
    to_port   = 22
    protocol  = "tcp"

    cidr_blocks = ["0.0.0.0/0"]

  }


  ingress {
    description = "Node Port"

    from_port = 30000
    to_port   = 32767
    protocol  = "tcp"

    cidr_blocks = ["0.0.0.0/0"]

  }


  egress {

    from_port = 0
    to_port   = 0
    protocol  = "-1"

    cidr_blocks = ["0.0.0.0/0"]

  }


  tags = {
    Name = "web-security-groups"

  }

}



resource "aws_instance" "minikube" {

  ami           = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name


  vpc_security_group_ids = [
    aws_security_group.minikube_sg.id
  ]




  tags = {
    Name = "Minikube-Server"

  }


}
