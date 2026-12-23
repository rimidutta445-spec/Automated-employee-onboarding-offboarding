Demo SSH keys are NOT included (private keys must never be shared or committed).

Create them on the control node from the project folder:

    bash generate_keys.sh

This creates rahul, priya and amit key pairs here. The .pub files are the public
keys that Ansible deploys to the servers. Keep the private keys on the control node only.
