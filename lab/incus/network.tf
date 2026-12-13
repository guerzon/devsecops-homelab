resource "incus_network" "devsecopslab" {
  name = "devsecopslab"

  config = {
    "ipv4.address" = var.network_address
    "ipv4.nat"     = "true"
  }
}
