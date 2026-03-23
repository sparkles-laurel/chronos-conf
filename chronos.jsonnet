local cloudConfig(name, packages=[], sshKey="") = {
  users: [
    {
      name: name,
      groups: 'sudo',
      shell: '/bin/bash',
      sudo: ['ALL=(ALL) NOPASSWD:ALL'],
      'ssh_authorized_keys': [sshKey],
    },
  ],
  package_update: true,
  packages: packages,
  write_files: [
    {
      path: '/etc/motd',
      content: 'Welcome to the ' + name + ' server!',
    },
  ],
};

// Generate the final object
local myConfig = cloudConfig(
  name='dev-admin',
  packages=['git', 'htop', 'vim'],
  sshKey='ssh-ed25519 AAAAC3Nza...'
);

// Output as YAML
std.manifestYamlDoc(myConfig)