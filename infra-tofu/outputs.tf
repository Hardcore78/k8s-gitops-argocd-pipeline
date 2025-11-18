output "vm_ipv4" {
  description = "IPv4 de la VM"
  value       = incus_instance.vm.ipv4_address
}

