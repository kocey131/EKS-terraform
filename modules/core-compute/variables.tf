variable "vpc_cidr" {
  description = "CIDR pour le VPC"
  type        = string
}

variable "project_name" {
  type        = string
}

variable "region" {
  type        = string
}

variable "public-01-subnet"{
  type = string
}
variable "public-02-subnet"{
  type = string
}
variable "public-03-subnet"{
  type = string
}
variable "private-01-subnet"{
  type = string
}
variable "private-02-subnet"{
  type = string
}
variable "private-03-subnet"{
  type = string
}

variable "public_key" {
  type = string 
  default = "~/.ssh/id_rsa_projet.pub"
  sensitive = true
}
