locals {
  region = "fra1"
}

resource "digitalocean_vpc" "k8s-vpc" {
  name     = "production-k8s"
  region   = local.region
  ip_range = "10.10.10.0/24"
}

resource "digitalocean_kubernetes_cluster" "foo" {
  name   = "production-k8s-cluster"
  region = local.region
  vpc_uuid = digitalocean_vpc.k8s-vpc.id
  # Grab the latest version slug from `doctl kubernetes options versions` (e.g. "1.14.6-do.1"
  # If set to "latest", latest published version will be used.
  version = "1.36.0-do.3"

  node_pool {
    name       = "worker-pool"
    size       = "s-2vcpu-2gb"
    node_count = 3
  }
}
