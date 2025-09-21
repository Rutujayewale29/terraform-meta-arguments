data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
  
}
locals {
    ec2 = {
  "vm1" = {instance_type = "t2.micro", ami = data.aws_ami.ubuntu.id, key_name = "key_mumbai_region", availability_zone = "ap-south-1a"},
  "vm2" = {instance_type = "t2.small", ami = data.aws_ami.ubuntu.id, key_name = "key_mumbai_region", availability_zone = "ap-south-1b"}, 
  "vm3" = {instance_type = "t2.small", ami = data.aws_ami.ubuntu.id, key_name = "key_mumbai_region", availability_zone = "ap-south-1a"}
         }
}
resource "aws_instance" "my_instance" {
  for_each               = local.ec2
  ami                    = each.value.ami
  instance_type          = each.value.instance_type
  availability_zone      = each.value.availability_zone
  key_name               = each.value.key_name
  associate_public_ip_address = true
  tags = merge (
    {
      Name = "Instance-${each.key}"
    },
    var.tag_values
  )
    
  }
variable "tag_values" {
  type = map(string)
  default = {
    Environment = "Dev"
    Project     = "Terraform"
    Owner       = "admin"
    OS = "Ubuntu"
    batch = "29"
  }

  
}