
resource "aws_key_pair" "sshkey" {

    key_name = "aws-sshkey"
    public_key = file("awskeypair.pub")

    tags = {
        Environment = var.env
    }
}



resource "aws_security_group" "sg1" {

    name = "${var.env}-default_sg"
    description = "default security group"
    vpc_id = module.vpc.vpc_id

    ingress {

        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = [ "0.0.0.0/0" ]
        description = "ssh allow"
    }

    ingress {

        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = [ "0.0.0.0/0" ]
        description = "http allow"
        
    }

    egress {

        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = [ "0.0.0.0/0" ]
        description = "allow all outbound"
    }

    tags = {
        Name = "${var.env}-sg"
    }

}

resource "aws_instance" "first_instance" {

    key_name = aws_key_pair.sshkey.key_name
    instance_type = var.instance_type

    subnet_id = module.vpc.public_subnets[0]
    vpc_security_group_ids = [aws_security_group.sg1.id]
    associate_public_ip_address = true
    ami = var.ami_id   #ubuntu
    depends_on = [ aws_security_group.sg1 ]
    count = var.instance_count
    
    root_block_device {
      volume_size = var.env == "prd" ? 20 : 10
      volume_type = "gp3"
    } 

    tags = {
        Name = "${var.env}-EC2"
        Environment = var.env
    }

}