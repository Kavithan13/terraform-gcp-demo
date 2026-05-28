output "vpc_id" {
  value = module.network.vpc_id
}

output "subnet_id" {
  value = module.network.subnet_id
}

output "vm_ip" {
  value = module.compute.instance_ip
}

output "bucket_name" {
  value = module.storage.bucket_name
}