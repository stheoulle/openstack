resource "openstack_lb_loadbalancer_v2" "web_lb" {
  name          = "web-lb"
  vip_subnet_id = var.subnet_id
}

resource "openstack_lb_listener_v2" "web_listener" {
  name            = "web-listener"
  protocol        = "HTTP"
  protocol_port   = 80
  loadbalancer_id = openstack_lb_loadbalancer_v2.web_lb.id
}

resource "openstack_lb_pool_v2" "web_pool" {
  name           = "web-pool"
  protocol       = "HTTP"
  lb_method      = "ROUND_ROBIN"
  listener_id    = openstack_lb_listener_v2.web_listener.id
}


resource "openstack_lb_member_v2" "member_web1" {
  pool_id       = openstack_lb_pool_v2.web_pool.id
  address       = openstack_networking_port_v2.port_web1.all_fixed_ips[0]
  protocol_port = 80
  subnet_id     = var.subnet_id
}

resource "openstack_lb_member_v2" "member_web2" {
  pool_id       = openstack_lb_pool_v2.web_pool.id
  address       = openstack_networking_port_v2.port_web2.all_fixed_ips[0]
  protocol_port = 80
  subnet_id     = var.subnet_id
}
