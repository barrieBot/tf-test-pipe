#
# File that defines AWS Security Groups
#

# Create security group for the load balancer
resource "aws_security_group" "infc-elb-secgrp" {
  name        = "infc-elb-sg"
  description = "Security group for the INFC Load Balancer"
  vpc_id      = aws_vpc.infc-vpc.id # assign to created VPC

  # allow incoming traffic from all destinations on port 80 
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # allow outgoing traffic in general
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # give it the following name in aws
  tags = {
    "name" = "infc-elb-secgrp"
  }
}

# Create a Security Group for the webapp instances
resource "aws_security_group" "infc-web-secgrp" {
  name        = "infc-terrform-web-server"                                 # give it the following name
  description = "Security group for my INFC terraform web server instance" # add this description
  vpc_id      = aws_vpc.infc-vpc.id                                        # attach it to the following VPC which we just read the information form in the prior step

  # allow incoming traffic from the load balancer security group on port 80
  ingress {
    from_port       = 80    # Defines the port in which incoming traffic will be allowed  
    to_port         = 80    # Same value as only port 80 is allowed
    protocol        = "tcp" # Allow traffic with the TCP protocol
    security_groups = [aws_security_group.infc-elb-secgrp.id]
  }

  # allow outgoing traffic in general
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"          # no protocol constraint for outgoing traffic
    cidr_blocks = ["0.0.0.0/0"] # allow outbound traffic to all addresses 
  }

  # give it the name infc-web-secgrp
  tags = {
    "Name" = "infc-web-secgrp"
  }
}
