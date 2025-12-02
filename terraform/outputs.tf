output "web_lb_vip" {
  description = "VIP address of the web load balancer"
  value       = openstack_lb_loadbalancer_v2.web_lb.vip_address
}

output "db_ip" {
  description = "DB server IP"
  value       = openstack_networking_port_v2.port_db.all_fixed_ips[0]
}

output "app1_ip" {
  value = openstack_networking_port_v2.port_app1.all_fixed_ips[0]
}

output "app2_ip" {
  value = openstack_networking_port_v2.port_app2.all_fixed_ips[0]
}

output "web_lb_fip" {
  description = "Floating IP assigned to web load balancer (if created)"
  value       = length(var.floating_network_id) > 0 ? openstack_networking_floatingip_v2.web_lb_fip[0].address : ""
}

output "app1_fip" {
  description = "Floating IP for app1 (if created)"
  value       = length(var.floating_network_id) > 0 ? openstack_networking_floatingip_v2.app1_fip[0].address : ""
}

output "db_fip" {
  description = "Floating IP for db1 (if created)"
  value       = length(var.floating_network_id) > 0 ? openstack_networking_floatingip_v2.db_fip[0].address : ""
}
