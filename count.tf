/*resource "aws_instance" "my_instance" {
  ami                    = "ami-02d26659fd82cf299"
  instance_type          = "t2.small"
  availability_zone      = "ap-south-1a"
  key_name               = "key_mumbai_region"
  count                  = 3
  associate_public_ip_address = true
  tags = {
    Name = "Instance-${count.index + 1}"
  }
  
}*/