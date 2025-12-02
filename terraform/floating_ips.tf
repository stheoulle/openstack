// Allocate floating IPs and associate them to the LB VIP and some instance ports.
// Requires `var.floating_network_id` to be set to the external network ID.

resource "openstack_networking_floatingip_v2" "web_lb_fip" {
  count = length(var.floating_network_id) > 0 ? 1 : 0

  pool        = var.floating_network_id
  port_id     = openstack_lb_loadbalancer_v2.web_lb.vip_port_id
  description = "Floating IP for web load balancer VIP"
}

resource "openstack_networking_floatingip_v2" "app1_fip" {
  count = length(var.floating_network_id) > 0 ? 1 : 0

  pool        = var.floating_network_id
  port_id     = openstack_networking_port_v2.port_app1.id
  description = "Floating IP for app1"
}

resource "openstack_networking_floatingip_v2" "app2_fip" {
  count = length(var.floating_network_id) > 0 ? 1 : 0

  pool        = var.floating_network_id
  port_id     = openstack_networking_port_v2.port_app2.id
  description = "Floating IP for app2"
}

resource "openstack_networking_floatingip_v2" "db_fip" {
  count = length(var.floating_network_id) > 0 ? 1 : 0

  pool        = var.floating_network_id
  port_id     = openstack_networking_port_v2.port_db.id
  description = "Floating IP for db1"
}
