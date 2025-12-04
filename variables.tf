variable "vpc_cidr" {
  description = "CIDR pour le VPC"
  default = "10.0.0.0/16"
}

variable "public-01-subnet" {
  default = "10.0.1.0/24"
}
variable "public-02-subnet" {
  default = "10.0.2.0/24"
}

variable "public-03-subnet" {
  default = "10.0.3.0/24"
}
variable "private-01-subnet" {
  default = "10.0.10.0/24"
}
variable "private-02-subnet" {
  default = "10.0.20.0/24"
}

variable "private-03-subnet" {
  default = "10.0.30.0/24"
}

variable "project_name" {
  default = "EKS-terraform-grp07"
  type = string
}

variable "region" {
  type        = string
  default = "eu-west-3"
}