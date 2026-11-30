##create ec2 instance in each region from provider block using alias

resource "aws_instance" "us_east_1_instance" {
  provider = aws.devregion
  ami      = "ami-05e9c1ac299187fc9" # Example AMI ID for us-east-1
  instance_type = "t2.micro"
}


resource "aws_vpc" "us_west_2_vpc" {
  provider = aws.nonprodregion
  cidr_block = "10.0.0.0/16" 
}

resource "aws_subnet" "us_west_2_subnet" {
  provider = aws.nonprodregion
  vpc_id = aws_vpc.us_west_2_vpc.id
  cidr_block = "10.0.1.0/24"
}


resource "aws_instance" "us_west_2_instance" {
 provider = aws.nonprodregion
  ami      = "ami-0fd83bac0b1385118" # Example AMI ID for us-west-2
  subnet_id = aws_subnet.us_west_2_subnet.id
  instance_type = "t2.micro"
}
resource "aws_instance" "eu_central_1_instance" {
  
  provider = aws.prodregion
  ami      = "ami-0fd83bac0b1385118" # Example AMI ID for eu-central-1
  instance_type = "t2.micro"
  subnet_id = aws_subnet.us_west_2_subnet.id
}

