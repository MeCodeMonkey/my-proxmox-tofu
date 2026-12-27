# ========================================== #
#          PROXMOX OPENTOFU - MAIN           #
# ========================================== #

# -----===== LOCALS BLOCK =====----- #
locals {}

# -----===== SOPS FILE CONFIGURATION =====----- #
data "sops_file" "secrets" {
  source_file = "${path.module}/../linux-containers.sops.yaml"
}
