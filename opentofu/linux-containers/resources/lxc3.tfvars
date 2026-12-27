# ======================================== #
#      LXC3 - TFVARS (MAXIMUM CONFIG)      #
# ======================================== #

# -----===== LXC CONFIGURATION =====----- #
lxc_id          = 300
lxc_name        = "lxc3"
lxc_description = "LXC-3: TO THE MAX"
lxc_tags        = ["debian", "lxc", "maximum"]
lxc_pool_id     = "containers"

# ----- Infrastructure ----- #
node_name    = "cool-node"
storage_pool = "local-btrfs"
bridge       = "vmbr0"
domain_name  = "cool.domain"
dns_servers  = ["10.1.30.1"]

# ----- Lifecycle ----- #
lxc_unprivileged                         = true
lxc_protection                           = false
lxc_start_on_boot                        = true
lxc_started                              = true
lxc_template_creation                    = false
lxc_migrate                              = false
lxc_purge_on_destroy                     = true
lxc_delete_unreferenced_disks_on_destroy = false

# ----- Timeouts ----- #
lxc_timeout_create  = "10m"
lxc_timeout_clone   = "10m"
lxc_timeout_delete  = "10m"
lxc_timeout_migrate = "10m"
lxc_timeout_update  = "10m"

# ----- Startup ----- #
lxc_startup_order  = 3
lxc_startup_delay  = 60
lxc_shutdown_delay = 60

# ----- Console ----- #
lxc_console_enabled = true
lxc_console_type    = "tty"
lxc_tty_count       = 2

# ----- CPU ----- #
lxc_cpu_architecture = "amd64"
lxc_cores            = 3
lxc_cpu_limit        = 4096
lxc_cpu_units        = 2048

# ----- Memory ----- #
lxc_memory = 8192
lxc_swap   = 1024

# ----- Disk ----- #
lxc_disk_size          = 300
lxc_disk_acl           = true
lxc_disk_mount_options = ["noatime"]
lxc_disk_quota         = false
lxc_disk_replication   = false

# ----- Mount Points ----- #
lxc_mount_points = [
  {
    volume        = "local-data:30"
    path          = "/mnt/data"
    size          = "50G"
    backup        = false
    read_only     = false
    replicate     = false
    acl           = true
    mount_options = ["noatime"]
  },
]

# ----- Network Interface ----- #
lxc_interface_name         = "net0"
lxc_vlan_id                = 30
lxc_interface_firewall     = true
lxc_interface_enabled      = true
lxc_interface_host_managed = false
lxc_interface_mac_address  = null
lxc_interface_mtu          = null
lxc_interface_rate_limit   = null

# ----- Wait for IP ----- #
lxc_wait_for_ip = {
  ipv4    = true
  timeout = "5m"
}

# ----- Device Passthrough ----- #
lxc_device_passthrough = [
  {
    path = "/dev/net/tun"
    mode = "0666"
    uid  = 0
    gid  = 0
  },
]

# ----- Operating System ----- #
lxc_os_type = "debian"
lxc_img_url = "https://download.proxmox.com/images/system/debian-13-standard_13.1-2_amd64.tar.zst"

lxc_img_overwrite_unmanaged = false
lxc_img_upload_timeout      = "10m"
lxc_img_checksum            = null
lxc_img_checksum_algorithm  = null

# ----- Features ----- #
lxc_nesting = false
lxc_keyctl  = false
lxc_fuse    = false

# ----- IDMAP ----- #
lxc_idmaps = [
  {
    type         = "uid"
    container_id = 0
    host_id      = 100000
    size         = 65536
  },
  {
    type         = "gid"
    container_id = 0
    host_id      = 100000
    size         = 65536
  },
]

# ----- Environment Variables ----- #
lxc_environment_variables = {
  TZ = "UTC"
}

# ----- Initialization ----- #
lxc_ip_address = "10.1.30.60/24"
lxc_gateway    = "10.1.30.1"

lxc_root_password = "users.admin.lxc3_root_password"
ssh_keys = [
  "users.admin.lxc3_ssh_public_key",
]

# -----===== FIREWALL =====----- #
firewall_enabled = true
firewall_group   = "LXC3"

# -----===== BACKUPS =====----- #
backup_schedule = "*-*-* 06:00"
backup_mailto   = ["cool@email.com"]