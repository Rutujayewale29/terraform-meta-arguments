#create vpc
/*resource "aws_vpc" "my-vpc" {
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "my-vpc"
    }
}
# create subnet
resource "aws_subnet" "my-subnet" {
    vpc_id = aws_vpc.my-vpc.id
    cidr_block = "10.0.1.0/24"
    availability_zone = "ap-south-1a"   
    tags = {
        Name = "my-subnet"
    }   
    depends_on = [aws_vpc.my-vpc]
}*/

#Example2

/*resource "aws_instance" "myEC2" {
    ami = "ami-02d26659fd82cf299"
    associate_public_ip_address = false
    instance_type = "t2.micro"
    key_name = "key_mumbai_region"
    tags = {
      Name = "myEC2-instance"
    }
  depends_on = [ aws_security_group.mysg ]
}

resource "aws_security_group" "mysg" {
    name = "my-security-group"
    description = "Security group for my EC2 instance"
}*/