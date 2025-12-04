output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_subnet_ids" {
  value = [
    aws_subnet.public_01.id,
    aws_subnet.public_02.id,
    aws_subnet.public_03.id
  ]
}

output "private_subnet_ids" {
  value = [
    aws_subnet.private_01.id,
    aws_subnet.private_02.id,
    aws_subnet.private_03.id
  ]
}

output "sg" {
  value = aws_security_group.sg.id
}

output "instance_id" {
  value = aws_instance.amazon-linux-t2micro.id
}