# Automated Employee Onboarding and Offboarding with Ansible

## Project Overview

This project automates employee account lifecycle management on Linux servers using Ansible.

It provides an automated way to create employee accounts, configure SSH authentication, assign department-based permissions, and securely disable accounts when employees leave an organization.

## Objectives

- Automate Linux user account creation.
- Manage department-based groups and sudo permissions.
- Configure SSH public key authentication.
- Securely disable employee accounts during offboarding.
- Archive employee home directories for backup.
- Maintain consistent configurations across multiple Linux servers.

## Technologies Used

- Ansible
- Red Hat Enterprise Linux 9
- Linux Administration
- YAML
- Bash Scripting
- SSH Authentication
- Git and GitHub

## Lab Environment

| Machine | Role |
|---|---|
| ansible-server | Ansible Control Node |
| node1 | Managed Node |
| node2 | Managed Node |

## Main Features

### Employee Onboarding
- Creates Linux user accounts.
- Creates department groups.
- Assigns department-based sudo permissions.
- Configures SSH public keys.
- Creates secure SSH directories.

### Employee Offboarding
- Terminates active user sessions.
- Removes SSH authorized keys.
- Locks and expires user accounts.
- Changes the login shell to `/sbin/nologin`.
- Archives employee home directories.

## Project Structure

```text
onboarding-project/
├── README.md
├── ansible.cfg
├── site.yml
├── report.yml
├── generate_keys.sh
├── inventory/
├── group_vars/
├── files/
└── roles/
    └── employee_lifecycle/
        └── tasks/
            ├── main.yml
            ├── onboard.yml
            └── offboard.yml
```

## Setup and Execution

Generate demo SSH keys:

```bash
bash generate_keys.sh
```

Test connectivity:

```bash
ansible all -m ping
```

Check playbook syntax:

```bash
ansible-playbook site.yml --syntax-check
```

Run the onboarding and offboarding automation:

```bash
ansible-playbook site.yml
```

Run again to check idempotency:

```bash
ansible-playbook site.yml
```

## Security Concepts

- Least Privilege
- SSH Key Authentication
- Secure File Permissions
- Account Locking
- Session Termination
- Backup and Recovery
- Idempotent Automation

## Testing

The project includes connectivity checks, playbook syntax validation, account verification, SSH authentication testing, and repeated execution to check idempotency.

## Project Maintainer

**Ayantika Dutta**

Repository maintained by Ayantika Dutta.

This repository is a personal portfolio copy of a project developed collaboratively. Individual contributions should be credited accurately.

## Future Improvements

- Ansible Vault integration.
- HR data integration.
- Centralized audit logging.
- LDAP/FreeIPA integration.
- Improved backup security.