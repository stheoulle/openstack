#####################################
# Web servers
#####################################

resource "openstack_compute_instance_v2" "web1" {
  name      = "web1"
  image_id  = var.image_id
  flavor_id = var.flavor

  network {
    port = openstack_networking_port_v2.port_web1.id
  }
}

resource "openstack_compute_instance_v2" "web2" {
  name      = "web2"
  image_id  = var.image_id
  flavor_id = var.flavor

  network {
    port = openstack_networking_port_v2.port_web2.id
  }
}

#####################################
# App servers
#####################################

resource "openstack_compute_instance_v2" "app1" {
  name      = "app1"
  image_id  = var.image_id
  flavor_id = var.flavor

  user_data = file("${path.module}/user_data/app1.sh")

  network {
    port = openstack_networking_port_v2.port_app1.id
  }
}

resource "openstack_compute_instance_v2" "app2" {
  name      = "app2"
  image_id  = var.image_id
  flavor_id = var.flavor

  user_data = file("${path.module}/user_data/app2.sh")

  network {
    port = openstack_networking_port_v2.port_app2.id
  }
}

#####################################
# Database server
#####################################

resource "openstack_compute_instance_v2" "db1" {
  name      = "db1"
  image_id  = var.image_id
  flavor_id = var.flavor

  user_data = file("${path.module}/user_data/db.sh")

  network {
    port = openstack_networking_port_v2.port_db.id
  }
}
