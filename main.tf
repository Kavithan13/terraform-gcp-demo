module "network" {
  source      = "./modules/network"
  vpc_name    = "demo-vpc"
  subnet_name = "demo-subnet"
  cidr        = "10.0.1.0/24"
  region      = var.region
}

module "compute" {
  source        = "./modules/compute"
  instance_name = "demo-vm"
  zone          = var.zone
  network       = module.network.vpc_id
  subnet        = module.network.subnet_id
}

module "storage" {
  source      = "./modules/storage"
  bucket_name = var.bucket_name
  location    = var.region
}
