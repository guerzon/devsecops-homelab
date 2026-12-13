# devsecops lab

This is a reference Kubernetes platform with security defaults builtin.

## Plan

| Layer | Implementation |
|---|---|
| Lab infrastructure | OpenTofu, Incus VMs (QEMU), Ubuntu 26.04 |
| OS hardening | Ansible |

## Prerequisites

Incus:

```bash
incus admin init
sudo usermod -aG incus-admin "$USER"

newgrp incus-admin

incus info

# disable incus firewall, use the host firewall
incus network set devsecopslab ipv6.firewall=false
incus network set devsecopslab ipv4.firewall=false

# allow traffic to and from any additional networks
sudo ufw allow in on devsecopslab
sudo ufw route allow in on devsecopslab
sudo ufw route allow out on devsecopslab
```

OpenTofu:

Debian installation: <https://opentofu.org/docs/intro/install/deb/>

### Ansible

```bash
# if running on Debian:
sudo apt install python3-venv python3-pip

# in a virtual environment:
pip install -r requirements.txt
```

## Quick start
 
1. Create the lab environment:
 
    ```bash
    cd lab/incus && tofu init && tofu apply
    ```
 
2. Take a baseline snapshot of each VM:

    ```bash
    incus snapshot create controlplane-1 snapshot-20261212-001
    incus snapshot create worker-1 snapshot-20261212-001
    incus snapshot create worker-2 snapshot-20261212-001
    ```

3. Setup Ansible:
 
   ```bash
   cd ansible
   python3 -m venv .venv && source .venv/bin/activate
   pip install -r requirements.lock.txt
   ansible-galaxy collection install -r requirements.yml

   # Hardening
   git clone --depth 1 https://github.com/ansible-lockdown/UBUNTU26-CIS.git roles/UBUNTU26-CIS
   
   # Wazuh
   git clone --branch v4.14.11 https://github.com/wazuh/wazuh-ansible.git roles/wazuh-ansible
   ```

4. Build everything (OS hardening):
 
   ```bash
   ansible-playbook playbooks/site.yml
   ```
