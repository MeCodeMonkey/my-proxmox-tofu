# ======================================== #
#          PROXMOX - LXC TERRAFORM         #
# ======================================== #

# -----===== LXC CONFIGURATION =====----- #
resource "proxmox_virtual_environment_container" "lxc" {

  vm_id       = var.lxc_id
  node_name   = var.node_name
  description = var.lxc_description
  tags        = var.lxc_tags
  pool_id     = var.lxc_pool_id

  unprivileged  = var.lxc_unprivileged
  protection    = var.lxc_protection
  start_on_boot = var.lxc_start_on_boot
  started       = var.lxc_template_creation ? false : var.lxc_started
  template      = var.lxc_template_creation
  migrate       = var.lxc_migrate

  purge_on_destroy                     = var.lxc_purge_on_destroy
  delete_unreferenced_disks_on_destroy = var.lxc_delete_unreferenced_disks_on_destroy

  timeout_create  = var.lxc_timeout_create
  timeout_clone   = var.lxc_timeout_clone
  timeout_delete  = var.lxc_timeout_delete
  timeout_migrate = var.lxc_timeout_migrate
  timeout_update  = var.lxc_timeout_update

  dynamic "clone" {
    for_each = var.lxc_clone == null ? [] : [var.lxc_clone]
    content {
      vm_id        = clone.value.vm_id
      node_name    = try(clone.value.node_name, null)
      datastore_id = try(clone.value.datastore_id, null)
      full         = try(clone.value.full, true)
    }
  }

  startup {
    order      = var.lxc_startup_order
    up_delay   = var.lxc_startup_delay
    down_delay = var.lxc_shutdown_delay
  }

  console {
    enabled   = var.lxc_console_enabled
    type      = var.lxc_console_type
    tty_count = var.lxc_tty_count
  }

  cpu {
    architecture = var.lxc_cpu_architecture
    cores        = var.lxc_cores
    limit        = var.lxc_cpu_limit
    units        = var.lxc_cpu_units
  }

  memory {
    dedicated = var.lxc_memory
    swap      = var.lxc_swap
  }

  disk {
    datastore_id  = var.storage_pool
    size          = var.lxc_disk_size
    acl           = var.lxc_disk_acl
    mount_options = var.lxc_disk_mount_options
    quota         = var.lxc_disk_quota
    replicate     = var.lxc_disk_replication
  }

  dynamic "mount_point" {
    for_each = var.lxc_mount_points
    content {
      volume        = mount_point.value.volume
      path          = mount_point.value.path
      size          = try(mount_point.value.size, null)
      backup        = try(mount_point.value.backup, null)
      read_only     = try(mount_point.value.read_only, null)
      replicate     = try(mount_point.value.replicate, null)
      acl           = try(mount_point.value.acl, null)
      mount_options = try(mount_point.value.mount_options, null)
    }
  }

  network_interface {
    name         = var.lxc_interface_name
    bridge       = var.bridge
    vlan_id      = var.lxc_vlan_id
    firewall     = var.lxc_interface_firewall
    enabled      = var.lxc_interface_enabled
    host_managed = var.lxc_interface_host_managed
    mac_address  = var.lxc_interface_mac_address
    mtu          = var.lxc_interface_mtu
    rate_limit   = var.lxc_interface_rate_limit
  }

  dynamic "wait_for_ip" {
    for_each = var.lxc_wait_for_ip == null ? [] : [var.lxc_wait_for_ip]
    content {
      ipv4       = try(wait_for_ip.value.ipv4, false)
      ipv6       = try(wait_for_ip.value.ipv6, false)
      timeout    = try(wait_for_ip.value.timeout, "5m")
      cidrs      = try(wait_for_ip.value.cidrs, null)
      interfaces = try(wait_for_ip.value.interfaces, null)
    }
  }

  dynamic "device_passthrough" {
    for_each = var.lxc_device_passthrough
    content {
      path       = device_passthrough.value.path
      mode       = try(device_passthrough.value.mode, null)
      uid        = try(device_passthrough.value.uid, null)
      gid        = try(device_passthrough.value.gid, null)
      deny_write = try(device_passthrough.value.deny_write, null)
    }
  }

  dynamic "operating_system" {
    for_each = var.lxc_clone == null ? [1] : []
    content {
      template_file_id = proxmox_download_file.lxc_img[0].id
      type             = var.lxc_os_type
    }
  }

  features {
    nesting = var.lxc_nesting
    keyctl  = var.lxc_keyctl
    fuse    = var.lxc_fuse
  }

  dynamic "idmap" {
    for_each = var.lxc_idmaps
    content {
      type         = idmap.value.type
      container_id = idmap.value.container_id
      host_id      = idmap.value.host_id
      size         = idmap.value.size
    }
  }

  environment_variables = var.lxc_environment_variables

  initialization {
    hostname = var.lxc_name

    dns {
      domain  = var.domain_name
      servers = var.dns_servers
    }

    ip_config {
      ipv4 {
        address = var.lxc_ip_address
        gateway = var.lxc_gateway
      }
    }

    user_account {
      keys = [
        for key_path in var.lxc_ssh_keys :
        data.sops_file.secrets.data[key_path]
      ]
      password = data.sops_file.secrets.data[var.lxc_root_password]
    }
  }
}

# -----===== LXC IMAGE FILE =====----- #
resource "proxmox_download_file" "lxc_img" {
  count        = var.lxc_clone == null ? 1 : 0
  content_type = "vztmpl"
  datastore_id = var.storage_pool
  node_name    = var.node_name
  url          = var.lxc_img_url

  overwrite_unmanaged = var.lxc_img_overwrite_unmanaged
  upload_timeout      = var.lxc_img_upload_timeout
  checksum            = var.lxc_img_checksum
  checksum_algorithm  = var.lxc_img_checksum_algorithm
}
