data "digitalocean_ssh_key" "default" {
  name = var.ssh_key_name
}

resource "digitalocean_droplet" "web" {

  name   = var.droplet_name
  region = var.region
  size   = var.size
  image  = var.image

  ssh_keys = [
    data.digitalocean_ssh_key.default.id
  ]
}

resource "local_file" "ansible_inventory" {

  filename = "${path.module}/ansible/inventory.ini"

  content = templatefile("${path.module}/inventory.tpl", {
    droplet_ip = digitalocean_droplet.web.ipv4_address
  })
}
