# WK5

Student ID: 101476000  
Student Name: Carlos Figuera

This week appears to cover TCP and UDP traffic generation, packet analysis, and an SSH port
change exercise. The files below should be produced from your own test traffic.

Expected text artifact:

- `ssh_port_change.txt`

Expected screenshots:

- `analyzing_tcp_packets_1.png`
- `packetsender_tcp_1.png`
- `packetsender_udp_1.png`
- `packetsender_udp_3.png`
- `ssh_port_change_1.png`
- `wireshark_advanced_tcp_1.png`
- `wireshark_advanced_tcp_2.png`
- `wireshark_tcp_1.png`
- `wireshark_udp_1.png`

Suggested workflow:

1. Use Packet Sender or a similar tool to generate TCP traffic toward a host you control.
2. Capture the traffic in Wireshark and save screenshots for both TCP and UDP analysis.
3. If your lab includes changing the SSH listening port, document:
   the config change in `sshd_config`,
   the firewall update,
   the service restart,
   and a successful login using the new port.

Suggested commands for the SSH section on Linux:

```bash
sudo cp /etc/ssh/sshd_config /etc/ssh/sshd_config.bak
sudo nano /etc/ssh/sshd_config
sudo ufw allow 2222/tcp
sudo systemctl restart ssh
ssh your-user@your-host -p 2222
```

What to include in `ssh_port_change.txt`:

- The exact commands you ran.
- The new SSH port you configured.
- Confirmation that the service restarted successfully.
- A short note confirming the login test on the new port.

Do not leave borrowed output in this folder. Replace everything with your own captures and notes.
