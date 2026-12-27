# ======================================== #
#       LXC1 - TFVARS (BARE MINIMUM)       #
# ======================================== #

# -----===== LXC CONFIGURATION =====----- #
lxc_id   = 100
lxc_name = "lxc1"

# ----- Infrastructure ----- #
node_name    = "cool-node"
storage_pool = "local-btrfs"
bridge       = "vmbr0"
domain_name  = "cool.domain"
dns_servers  = ["10.1.10.1"]

# ----- Clone ----- #
lxc_clone = { vm_id = 999 }

# ----- User Configuration ----- #
lxc_ssh_keys = ["users.admin.lxc1_ssh_public_key"]

# -----===== FIREWALL =====----- #
firewall_enabled = true
firewall_group   = "LXC1"

# -----===== BACKUPS =====----- #
backup_schedule = "*-*-* 02:00"
backup_mailto   = ["cool@email.com"]
