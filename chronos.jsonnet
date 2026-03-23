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
  name='chronos',
  packages=['git', 
            'htop', 
            'vim', 
            'lighttpd', 
            'ufw'],
  sshKey='ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAUVoLmWns8R4fvhVGp25snD3joNM4jrD4Prm6BImJ5Q sparkles@katie.alt.getconfigured.org'
);

// Output as YAML
'#cloud-config\n\r' + std.manifestYamlDoc(myConfig)