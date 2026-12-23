# Live demo commands

Run on the control node, from `~/onboarding-project`.

```bash
cat group_vars/all.yml                         # 1. show the data file
ansible all -m ping                            # 2. check connection
ansible-playbook site.yml --syntax-check
ansible-playbook site.yml                      # 3. onboard everyone
ansible-playbook site.yml                      # 4. idempotency: changed=0
ansible node1 -m shell -a "id rahul; id priya; id amit"          # 5. verify
ansible node1 -m shell -a "sudo -l -U rahul | tail -2"
ansible node1 -m shell -a "sudo -l -U priya | tail -2"
ssh -i files/keys/amit amit@192.168.10.2 hostname                # login works
sed -i '/username: amit/,/ssh_key/ s/state: active/state: offboarded/' group_vars/all.yml   # 6. offboard Amit
ansible-playbook site.yml
ssh -o BatchMode=yes -o PasswordAuthentication=no -i files/keys/amit amit@192.168.10.2 hostname   # 7. denied
ansible node1 -m shell -a "chage -l amit | grep 'Account expires'; getent passwd amit; ls -l /var/backups"
ansible-playbook site.yml                      # final run: changed=0
```

To reset for another demo, set Amit back to `state: active` and remove the demo users on the nodes.
