resource "openstack_networking_port_v2" "port_web1" {
  network_id = var.network_id

  fixed_ip {
    subnet_id = var.subnet_id
  }
}

resource "openstack_networking_port_v2" "port_web2" {
  network_id = var.network_id

  fixed_ip {
    subnet_id = var.subnet_id
  }
}

resource "openstack_networking_port_v2" "port_app1" {
  network_id = var.network_id

  fixed_ip {
    subnet_id = var.subnet_id
  }
}

resource "openstack_networking_port_v2" "port_app2" {
  network_id = var.network_id

  fixed_ip {
    subnet_id = var.subnet_id
  }
}

resource "openstack_networking_port_v2" "port_db" {
  network_id = var.network_id

  fixed_ip {
    subnet_id = var.subnet_id
  }
}
