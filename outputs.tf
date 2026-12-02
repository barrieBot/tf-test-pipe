#
# File that defines any outputs the Terraform script shall make
#

# define an output for the load balancer public dns name
output "lb_dns" {
  value = aws_elb.infc-web-lb.dns_name
}
