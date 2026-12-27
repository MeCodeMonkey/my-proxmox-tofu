# ======================================== #
#         LXC2 - TFVARS (STANDARD)         #
# ======================================== #

# -----===== LXC CONFIGURATION =====----- #
lxc_id          = 200
lxc_name        = "lxc2"
lxc_description = "LXC-2: The standard, average, even mayeb normal, container"
lxc_tags        = ["lxc", "containers", "standard"]
lxc_pool_id     = "containers"

# ----- Infrastructure ----- #
node_name    = "cool-node"
storage_pool = "local-btrfs"
bridge       = "vmbr0"
domain_name  = "cool.domain"
dns_servers  = ["10.1.10.1"]

# ----- Lifecycle ----- #
lxc_unprivileged  = true
lxc_start_on_boot = true
lxc_started       = true
lxc_protection    = false

# ----- CPU ----- #
lxc_cores     = 2
lxc_cpu_limit = 2

# ----- Memory ----- #
lxc_memory = 2048
lxc_swap   = 512

# ----- Disk ----- #
lxc_disk_size = 200

# ----- Network ----- #
lxc_vlan_id    = 20
lxc_ip_address = "10.1.20.40/24"
lxc_gateway    = "10.1.20.1"

# ----- Operating System ----- #
lxc_os_type = "debian"
lxc_img_url = "https://download.proxmox.com/images/system/debian-13-standard_13.1-2_amd64.tar.zst"

# ----- User Configuration ----- #
lxc_root_password = "users.admin.lxc2_root_password"
ssh_keys = [
  "users.admin.lxc2_ssh_public_key",
]

# -----===== FIREWALL =====----- #
firewall_enabled = true
firewall_group   = "LXC2"

# -----===== BACKUPS =====----- #
backup_schedule = "*-*-* 04:00"
backup_mailto   = ["cool@email.com"]
