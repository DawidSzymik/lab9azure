#!/bin/bash

  # Wyłącz root login przez SSH
  - sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin no/' /etc/ssh/sshd_config
  - sed -i 's/#PasswordAuthentication yes/PasswordAuthentication no/' /etc/ssh/sshd_config
  
  # Restart SSH
  - systemctl restart ssh
  
  # Logowanie
  - echo "Minimal jump-host initialized at $(date)" >> /var/log/jump-host.log
  