# ========================================== #
#          OPENTOFU - ROOT VARIABLES         #
# ========================================== #

# -----===== NODE CONFIGURATION =====----- #
variable "node_name" {
  description = "Proxmox node name"
  type        = string
  default     = "NODE_NAME_GOES_HERE"
}

variable "storage_pool" {
  description = "Storage pool for disks"
  type        = string
}

variable "bridge" {
  description = "Network bridge"
  type        = string
  default     = "NETWORK_BRIDGE_GOES_HERE"
}

variable "dns_servers" {
  description = "DNS servers"
  type        = list(string)
  default     = ["1.1.1.1"]
}

variable "domain_name" {
  description = "Domain name for resources"
  type        = string
  default     = "DOMAIN_NAME_GOES_HERE"
}

# -----===== LXC CONFIGURATION =====----- #
variable "lxc_id" {
  description = "LXC container ID"
  type        = number
}

variable "lxc_name" {
  description = "LXC hostname"
  type        = string
}

variable "lxc_description" {
  description = "LXC description"
  type        = string
  default     = ""
}

variable "lxc_tags" {
  description = "LXC tags"
  type        = list(string)
  default     = []
}

variable "lxc_pool_id" {
  description = "Proxmox pool ID to assign the container to"
  type        = string
  default     = null
}

# ----- Lifecycle ----- #
variable "lxc_unprivileged" {
  description = "Whether to create an unprivileged container"
  type        = bool
  default     = true
}

variable "lxc_protection" {
  description = "Enable Proxmox protection flag for container"
  type        = bool
  default     = false
}

variable "lxc_start_on_boot" {
  description = "Start container when host boots"
  type        = bool
  default     = true
}

variable "lxc_started" {
  description = "Whether the container should be started"
  type        = bool
  default     = true
}

variable "lxc_start_on_boot" {
  description = "Start container when host boots"
  type        = bool
  default     = true
}

variable "lxc_started" {
  description = "Whether the container should be started"
  type        = bool
  default     = true
}

variable "lxc_template_creation" {
  description = "Create the container as a template."
  type        = bool
  default     = false
}

variable "lxc_migrate" {
  description = "Migrate the container when its node changes."
  type        = bool
  default     = false
}

variable "lxc_purge_on_destroy" {
  description = "Purge backup / replication / HA references on destroy."
  type        = bool
  default     = true
}

variable "lxc_delete_unreferenced_disks_on_destroy" {
  description = "Delete detached disks on destroy."
  type        = bool
  default     = false
}

# ----- Timeouts ----- #
variable "lxc_timeout_create" {
  description = "Timeout for container creation"
  type        = string
  default     = "10m"
}
variable "lxc_timeout_clone" {
  description = "Timeout for container clone"
  type        = string
  default     = "10m"
}
variable "lxc_timeout_delete" {
  description = "Timeout for container deletion"
  type        = string
  default     = "10m"
}
variable "lxc_timeout_migrate" {
  description = "Timeout for container migration"
  type        = string
  default     = "10m"
}
variable "lxc_timeout_update" {
  description = "Timeout for container update"
  type        = string
  default     = "10m"
}

# ----- Clone ----- #
variable "lxc_clone" {
  description = "Clone from an existing container - set null to build from a template file."
  type = object({
    vm_id        = number
    node_name    = optional(string)
    datastore_id = optional(string)
    full         = optional(bool, true)
  })
  default = null
}

# ----- Startup ----- #
variable "lxc_startup_order" {
  description = "Startup order for containers"
  type        = number
  default     = null
}

variable "lxc_startup_delay" {
  description = "Startup delay for containers"
  type        = number
  default     = null
}

variable "lxc_shutdown_delay" {
  description = "Shutdown delay for containers"
  type        = number
  default     = null
}

# ----- Console ----- #
variable "lxc_console_enabled" {
  description = "Option to enable the console for containers"
  type        = bool
  default     = true
}

variable "lxc_console_type" {
  description = "If enabled, set the type of console to use for the container"
  type        = string
  default     = "tty"

  validation {
    condition     = contains(["console", "shell", "tty"], var.lxc_console_type)
    error_message = "lxc_console_type must be 'console', 'shell', or'tty'."
  }
}

variable "lxc_tty_count" {
  description = "Number of TTYs that can exist for a container"
  type        = number
  default     = 2
}

# ----- CPU ----- #
variable "lxc_cpu_architecture" {
  description = "CPU architecture to use for the container"
  type        = string
  default     = "DEFAULT_CPU_ARCHITECTURE"

  validation {
    condition     = contains(["amd64", "arm64", "armhf", "i386"], var.lxc_cpu_architecture)
    error_message = "lxc_cpu_architecture must be one of amd64, arm64, armhf, i386."
  }
}

variable "lxc_cores" {
  description = "Number of CPU cores for the container"
  type        = number
  default     = 1
}

variable "lxc_cpu_limit" {
  description = "CPU limit (0 = unlimited) for the container"
  type        = number
  default     = 0
}

variable "lxc_cpu_units" {
  description = "CPU units for the container"
  type        = number
  default     = 1024
}

# ----- Memory ----- #
variable "lxc_memory" {
  description = "Dedicated memory in MB for the container"
  type        = number
  default     = 1024
}

variable "lxc_swap" {
  description = "Swap size in MB for the container"
  type        = number
  default     = 512
}

# ----- Disk ----- #
variable "lxc_disk_size" {
  description = "Root filesystem size in GB for the container"
  type        = number
  default     = 25
}

variable "lxc_disk_acl" {
  description = "Option to enable disk acls for the container"
  type        = bool
  default     = false
}

variable "lxc_disk_mount_options" {
  description = "Disk mounting options for the container"
  type        = list(string)
  default     = []
}

variable "lxc_disk_quota" {
  description = "Option to enable a disk quota for the container"
  type        = bool
  default     = false
}

variable "lxc_disk_replication" {
  description = "Option to enable disk replication for the container"
  type        = bool
  default     = false
}

# ----- Mount Points ----- #
variable "lxc_mount_points" {
  description = "Additional bind or volume mounts for the container"
  type = list(object({
    volume        = string
    path          = string
    size          = optional(string)
    backup        = optional(bool)
    read_only     = optional(bool)
    replicate     = optional(bool)
    acl           = optional(bool)
    mount_options = optional(list(string))
  }))
  default = []
}

# ----- Network Interface ----- #
variable "lxc_interface_name" {
  description = "Interface name for the container to use"
  type        = string
  default     = "net0"
}

variable "lxc_vlan_id" {
  description = "VLAN ID for the network the container will reside in"
  type        = number
  default     = null
}

variable "lxc_interface_firewall" {
  description = "Option to enable the firewall on the interface the container uses"
  type        = bool
  default     = true
}

variable "lxc_interface_enabled" {
  description = "Option to enable the interface for the container to use"
  type        = bool
  default     = true
}

variable "lxc_interface_host_managed" {
  description = "Option to set if the interface used by the container is managed by the host"
  type        = bool
  default     = false
}

variable "lxc_interface_mac_address" {
  description = "Set the MAC address for the container interface to use"
  type        = string
  default     = null
}

variable "lxc_interface_mtu" {
  description = "Set the MTU of the container interface"
  type        = number
  default     = null
}

variable "lxc_interface_rate_limit" {
  description = "Set the rate limit in MB/s for the container interface"
  type        = number
  default     = null
}

# ----- Wait for IP ----- #
variable "lxc_wait_for_ip" {
  description = "Wait for an IP to appear after starting the container"
  type = object({
    ipv4       = optional(bool, false)
    ipv6       = optional(bool, false)
    timeout    = optional(string, "5m")
    cidrs      = optional(list(string))
    interfaces = optional(list(string))
  })
  default = null
}

# ----- Device Passthrough ----- #
variable "lxc_device_passthrough" {
  description = "Host devices to pass into the container"
  type = list(object({
    path       = string
    mode       = optional(string)
    uid        = optional(number)
    gid        = optional(number)
    deny_write = optional(bool)
  }))
  default = []
}

# ----- Operating System ----- #
variable "lxc_os_type" {
  description = "Container OS type (debian, ubuntu, alpine, etc)"
  type        = string
  default     = null
}

variable "lxc_img_url" {
  type        = string
  description = "URL of the LXC template image - set to null when using lxc_clone)"
  default     = null
}

variable "lxc_img_overwrite_unmanaged" {
  description = "Option to overwrite unmanaged container images"
  type        = bool
  default     = false
}

variable "lxc_img_upload_timeout" {
  description = "Set the timeout for the container image upload"
  type        = string
  default     = "10m"
}

variable "lxc_img_checksum" {
  description = "The checksum to use for the container image validation"
  type        = string
  default     = null
}

variable "lxc_img_checksum_algorithm" {
  type        = string
  description = "Checksum algorithm for the container image to use"
  default     = null

  validation {
    condition     = var.lxc_img_checksum_algorithm == null || contains(["md5", "sha1", "sha224", "sha256", "sha384", "sha512"], var.lxc_img_checksum_algorithm)
    error_message = "lxc_img_checksum_algorithm must be one of md5, sha1, sha224, sha256, sha384, sha512 or null."
  }
}

# ----- Features ----- #
variable "lxc_nesting" {
  description = "Enable nesting for the container"
  type        = bool
  default     = false
}

variable "lxc_keyctl" {
  description = "Enable keyctl() system call for the container"
  type        = bool
  default     = false
}

variable "lxc_fuse" {
  description = "Enable FUSE mounts for the container"
  type        = bool
  default     = false
}

# ----- IDMAP ----- #
variable "lxc_idmaps" {
  description = "UID/GID mappings for unprivileged containers."
  type = list(object({
    type         = string
    container_id = number
    host_id      = number
    size         = number
  }))
  default = []
}

# ----- Environment variables ----- #
variable "lxc_environment_variables" {
  type    = map(string)
  default = {}
}

# ----- Initialization ----- #
variable "lxc_ip_address" {
  type        = string
  description = "IPv4 address in CIDR form or dhcp"
  default     = "dhcp"
}

variable "lxc_gateway" {
  type        = string
  description = "IPv4 gateway - set null when using DHCP"
  default     = null
}

variable "lxc_ssh_keys" {
  type        = list(string)
  description = "List of SOPS dot-paths to SSH public keys for the root account"
  default     = []
}

variable "lxc_root_password" {
  description = "Root password"
  type        = string
  default     = ""
  sensitive   = true
}

# -----===== FIREWALL =====----- #
variable "firewall_enabled" {
  description = "Enable firewall on LXC"
  type        = bool
  default     = true
}

variable "firewall_group" {
  description = "Proxmox firewall security group to apply to LXC"
  type        = string
  default     = ""
}

# -----===== BACKUPS =====----- #
variable "backup_schedule" {
  type    = string
  default = "BACKUP_SCHEDULE_GOES_HERE"
}

variable "backup_mailto" {
  type    = list(string)
  default = ["EMAIL_ADDRESS_GOES_HERE"]
}
