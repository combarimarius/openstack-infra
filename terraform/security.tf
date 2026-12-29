resource "aws_security_group" "openstack_infra_sg" {
  name        = "openstack-infra"
  description = "Acces infra OpenStack"
  vpc_id      = aws_vpc.openstack_infra_vpc.id
}

resource "aws_vpc_security_group_ingress_rule" "access" {
  for_each = {
    ssh     = 22
    horizon = 80
  }

  security_group_id = aws_security_group.openstack_infra_sg.id
  description       = each.key
  cidr_ipv4         = var.my_ip
  from_port         = each.value
  to_port           = each.value
  ip_protocol       = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "out" {
  security_group_id = aws_security_group.openstack_infra_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
