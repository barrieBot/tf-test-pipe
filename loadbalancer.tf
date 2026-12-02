#
# File that defines the Load Balancer
#

# create a load balancer
resource "aws_elb" "infc-web-lb" {
  name     = "infc-web-load-balancer" # give it the following name
  internal = false                    # define it as non-internal 

  subnets   = aws_subnet.infc-pub-subnet[*].id # add the 2 created subents
  instances = aws_instance.web-server[*].id    # and assign the 2 created instances

  # assign the security group allowing incoming traffic on http port
  security_groups = [
    aws_security_group.infc-elb-secgrp.id
  ]

  # add a listener to port 80 with the http protocol
  listener {
    instance_port     = 80
    instance_protocol = "http"
    lb_port           = 80
    lb_protocol       = "http"
  }

  # health check if traffic on port 80 via http is received
  health_check {
    healthy_threshold   = 2
    unhealthy_threshold = 2
    timeout             = 5
    target              = "HTTP:80/"
    interval            = 30
  }

  cross_zone_load_balancing = true # allow load balancing across multiple availability zones
  connection_draining       = true # enables connection draining (keeps connections up even if instance connection goes down momentarily)

  # load balancer depends on route table-subnet links
  depends_on = [
    aws_route_table_association.infc-rt-subnet-link
  ]
}
