# ======================================= #
#             PROXMOX - OUTPUTS           #
# ======================================= #

# -----===== LXC OUTPUTS =====----- #
output "lxc_id" {
  description = "LXC container ID"
  value       = proxmox_virtual_environment_container.lxc[*].vm_id
}

output "lxc_name" {
  description = "LXC hostname"
  value       = proxmox_virtual_environment_container.lxc[*].initialization[*].hostname
}

output "lxc_ip_address" {
  description = "LXC IP address"
  value       = proxmox_virtual_environment_container.lxc.initialization[*].ip_config[*].ipv4[*].address
}

# -----===== FIREWALLS =====----- #
output "vm_firewall_options" {
  description = "Firewall option settings applied to the VM"
  value = {
    vm_id         = proxmox_virtual_environment_firewall_options.target.vm_id
    enabled       = proxmox_virtual_environment_firewall_options.target.enabled
    input_policy  = proxmox_virtual_environment_firewall_options.target.input_policy
    output_policy = proxmox_virtual_environment_firewall_options.target.output_policy
  }
}

output "firewall_security_group" {
  description = "Security group inserted into the VM's interface"
  value       = var.firewall_group
}

output "firewall_rule_security_group" {
  description = "Security group attached via firewall_rules"
  value       = var.firewall_group != "" ? var.firewall_group : null
}

# -----===== BACKUP OUTPUTS =====----- #
output "vm_backup_jobs" {
  description = "Backup jobs of VMs"
  value       = proxmox_backup_job.daily[*].id
}
