
# Threat Model

## Operating System

| ID | Threat | Control | Where | Verification | Phase |
|---|---|---|---|---|---|
| OS1 | SSH bruteforce, stolen login credentials | Key-only login, root user disabled, restricted users, limited ciphers, login rate limited | Ansible role `UBUNTU26-CIS` | OpenSCAP | 1 |
| OS2 | Unpatched OS vulnerabilities | Security updates, kubeadm packages pinned and upgraded deliberately | `UBUNTU26-CIS`, `kubeadm_common` | OpenSCAP | 1 |
| OS3 | Local privilege escalation | Restrictive sudo and PAM,AppArmor enforcement, kernel hardening, unused modules blacklisted | Ansible role `UBUNTU26-CIS` | OpenSCAP | 1 |
| OS4 | Unused services or open ports | Host firewall whitelist depending on the node role, unused packages and services removed | Ansible role `UBUNTU26-CIS` | Port scan in TBD | 1 |
| OS5 | Tampering | Use auditd for identity, config, and privileged commands, ensure log retention | Ansible `UBUNTU26-CIS` | Local Incus run | 1 |
