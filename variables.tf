variable "aws_region" {
  description = "AWS Region"
  type        = string
}


variable "instance_type" {
  description = "EC2 Instance Type"
  type        = string
}

variable "ami_id" {
  description = "Amazon Linux AMI"
  type        = string
}

variable "instance_name" {
  description = "EC2 Name Tag"
  type        = string
}

variable "key_name" {
  description = "AWS Key Pair Name"
  type        = string
}
