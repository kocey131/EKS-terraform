# Génération du key pair pour ssh
resource "aws_key_pair" "deployer" {
  key_name = "${var.project_name}-key"
  public_key = file(var.public_key)
}
resource "aws_instance" "amazon-linux-t2micro" {
  ami = data.aws_ami.amazon_linux_2023.id
  instance_type = "t3.micro"                                      # obligé d'utiliser T3.micro pour rester sur le free-tier 
  subnet_id     = aws_subnet.public_01.id
  vpc_security_group_ids = [aws_security_group.sg.id]
  key_name = aws_key_pair.deployer.key_name
  tags = {
    Name = "${var.project_name}-ec2"
  }
}