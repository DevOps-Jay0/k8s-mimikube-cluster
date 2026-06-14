output "instance_id" {
  value = aws_instance.minikube.id
}

output "public_ip" {
  value = aws_instance.minikube.public_ip
}

output "private_ip" {
  value = aws_instance.minikube.private_ip
}

output "security_group_id" {
  value = aws_security_group.minikube_sg.id
}
