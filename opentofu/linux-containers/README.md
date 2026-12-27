# OpenTofu - Linux Containers

## Prerequisites

As I have outlined within other files for this repo, I have tried to generalize the prerequesites for getting started to make the IaC (Infrastructure-as-Code) transition as easy as possible. However, Proxmox 9.X is pretty much required, so if you haven't updated, now is the time!

### Install OpenTofu

I won't go into this one too much, because it will depend on your OS, but just look at the official [OpenTofu Website](https://opentofu.org/) for more information.

### Define Your Configurations!

Throughout this section of the project, in the `resources` and `terraform` folder, you will need to define your configuration(s). 

1. To start, go into `providers.tf` and fill out your Proxmox node or cluster information. This includes, your SSH username and private key file location (that has ssh access to your Proxmox installation) along with your node connection information. Just a heads-up, this will NOT use your SSH config file, so you will have to define them in the project. 

```hcl
ssh {
    username = "PROXMOX_USERNAME"
    private_key = file("~/.ssh/PRIVATE_KEY_FILE_NAME")

    node {
        name = "NODE_NAME"
        address = "FQDN_FOR_NODE"
        port = PORT_NUMBER_GOES_HERE
    }
}
```

Also, worth mentioning here, if you have a different secrets management solution (whatever that may be), you will need to replace the SOPS pieces - it should mostly be 1-for-1 though. No matter how you do it, just don't put anything that would be a secret value, in plain text. For more information, see the `Secrets Management` section. 

2. Next, go into the `variables.tf` file and begin defining your default values. Not going to too much into this one, as they are mostly self-explainatory. All I will say, is when setting a default, try to think of a value that would "make sense" across your LXC deployments. For example, maybe don't set the default value of your virtual disk to 50PB (unless you have that much space, Mr. Moneybags).

3. The semi-final item, is defining your linux container configurations. Currently, you define them as their own individual .tfvars files. While this does sort of violate the DRY (Don't Repeat Yourself) mindset I have tried to adhere to with this project. I have outlined some reasons for this under the `Contextual Information` section.

```
# -----===== LXC CONFIGURATION =====----- #
lxc_id          = 100
lxc_name        = "lxc"
lxc_description = "LXC: The standard, average, maybe even normal, container"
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
lxc_vlan_id    = 10
lxc_ip_address = "10.1.10.40/24"
lxc_gateway    = "10.1.10.1"

# ----- Operating System ----- #
lxc_os_type = "debian"
lxc_img_url = "https://download.proxmox.com/images/system/debian-13-standard_13.1-2_amd64.tar.zst"

# ----- User Configuration ----- #
lxc_root_password = "users.admin.lxc_root_password"
ssh_keys = [
  "users.admin.lxc2_ssh_public_key",
]

# -----===== FIREWALL =====----- #
firewall_enabled = true
firewall_group   = "LXC"

# -----===== BACKUPS =====----- #
backup_schedule = "*-*-* 04:00"
backup_mailto   = ["cool@email.com"]
```

### Secrets Management

A big prerequisite, is secrets management. Obviously, every homelab will have a different approach to this, hell you might even just say f*ck it, and put everything in plain text .env file (please don't). This is just what I have setup, that works for me, AND it is semi-safe to commit to a repo - as long as, AI doesn't figure out how to break encryption, but then again, the banks would be screwed too so... oh well.

 - `.sops.yaml` defines the public age keys you will use for decrypting your secrets file
 - `linux-containers.sops.yaml` is the secrets file that you win use your age keys to decrypt

With some magic to make it work, in the main.tf file:
```hcl
data "sops_file" "secrets" {
  source_file = "${path.module}/../linux-containers.sops.yaml"
}
```

Pretty much all you need to do is...

Generate your age keys:
```bash
mkdir -p ~/.config/sops/age
age-keygen -pq -o ~/.config/sops/age/keys.txt # Generates post-quantum keys
```

Put the public key in the `.sops.yaml` file:
```bash
vim .sops.yaml
```

Encrypt the file with your new (private) age key:
```bash
sops encrypt -i file.yaml
```

Voila! Step 1, is down, now you can run `sops edit file.yml` and start filling in your secrets. Like I said, this is semi-safe to commit, as it is encrypted. The key generation command provided above should be post-quantum, but with AI (or a 3-letter agency), you never truly know.

## Contextual Information

The way the linux containers opentofu backend is currently constructed focuses on establishing each "resource" as it's own seperate environment. This has some pros and cons, one of which, is the semi-required `tofu.sh` wrapper script. 

This is because it maps (what would be) each environment as a specific linux containers resource, allowing for seperation of resource management. Which is great, because that means you can essentially deploy changes incrementally, and don't risk applying a change to EVERY LXC without testing it against one first, if you were to put them in a map. 

There are valid reasons to pick performing a deployment like how I am doing it vs using a map of resources to deploy - this is just what I run live in my homelab. Eventually, I will get around to defining another version of this that uses a map or maybe combine the current resource definitions and maps for blue / green deployments. This is just basically v1.0.0, improvements will come soonTM.

## Deployments

Now for the fun stuff! If you have everything you need defined, I have listed a couple of steps for running your first deployment.

### Step 1

Confirm that you have updated the project files to match the configuration you wish to deploy - refer to the `Prerequisites` section.

### Step 2

Run the `tofu.sh` script!

If you want to know how to use it, run the following command via the script:

```bash
./tofu.sh
```

This should output the necessary usage information with the values to pass, but basically, you will just pass the name of the tfvars file, and the command you want to run - plan, apply, destroy, etc.

Basic example of a deployment command is:

```bash
./tofu.sh development apply
```

I would put an example of the output from that command, but that would be really long, so just trust me bro. As long as you see this, you should be good, but it won't catch issues with your Proxmox account permissions so keep that in-mind.

```
Do you want to perform these actions?
  OpenTofu will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value: yes
```

### Step 3

Review the output of the script, it (more specifically OpenTofu) will tell you if there are any issues. If you hit anything related to permissions, unknown host, etc. review your PAM token permissions, PVE account permissions, or your provider configuration. 

Ideally, you should see something like below:

```
Apply complete!

ACTUAL OUTPUT COMING SOON
```

If you still have issues, see the `Troubleshooting` section below. I will try to keep it as comprehensive as possible, but some errors you may just need to figure out yourself.

## Troubleshooting

Can't connect to LXCs or Proxmox? Builds failing? Errors never before seen by man?

**"skill issue"**

In all honesty, I will lay out some possibly "expected" issues you might hit, but your homelab might be radically different than mine so there is no telling what the issue could be. Nowadays, people will just say ask AI, but that takes away from the fun of spending HOURS (sometimes days) just to find out it was something really simple. Either way, I will put some hopefully helpful errors -> solutions below - good luck.
