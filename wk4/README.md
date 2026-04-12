# WK4

Student ID: 101476000  
Student Name: Carlos Figuera

This week appears to focus on firewall inspection, `tcpdump`, and Wireshark captures.
I did not copy any content from the reference repository. This folder is a clean structure
that tells you exactly what to generate with your own environment and your own packet data.

Expected text artifacts:

- `iptables_rules_1.txt`
- `tcmpdump_step_1.txt`
- `tcmpdump_step_2.txt`
- `tcmpdump_step_3.txt`
- `tcmpdump_step_4.txt`
- `tcmpdump_step_5.txt`
- `tcmpdump_step_6.txt`
- `tcmpdump_step_7.txt`
- `tcmpdump_step_8.txt`
- `tcmpdump_step_9.txt`
- `tcmpdump_step_10.txt`
- `tcmpdump_step_11.txt`
- `tcmpdump_step_12.txt`

Expected screenshots:

- `wireshark_1.png`
- `wireshark_2.png`
- `using_wireshark_1.png`
- `using_wireshark_2.png`
- `using_wireshark_3.png`
- `using_wireshark_4.png`
- `using_wireshark_5.png`
- `using_wireshark_6.png`
- `using_wireshark_7.png`
- `using_wireshark_8.png`
- `using_wireshark_9.png`

Suggested commands on a Linux host:

```bash
sudo iptables -L -v > iptables_rules_1.txt
sudo tcpdump -D > tcmpdump_step_4.txt
sudo tcpdump -i eth0 -c 10 > tcmpdump_step_1.txt
sudo tcpdump -c 5 -i eth0 > tcmpdump_step_2.txt
sudo tcpdump -A -c 5 -i eth0 > tcmpdump_step_3.txt
sudo tcpdump -w tcpdump_step_6.pcap -i eth0 -c 10
sudo tcpdump -r tcpdump_step_6.pcap > tcmpdump_step_7.txt
sudo tcpdump -n -i eth0 -c 5 > tcmpdump_step_8.txt
sudo tcpdump -i eth0 -c 5 tcp > tcmpdump_step_9.txt
sudo tcpdump -i eth0 -c 5 port 22 > tcmpdump_step_10.txt
sudo tcpdump -i eth0 -c 5 host 147.182.144.203 > tcmpdump_step_11.txt
sudo tcpdump -i eth0 -c 5 dst 147.182.144.203 > tcmpdump_step_12.txt
```

What to capture in Wireshark:

1. Open the network interface carrying your traffic.
2. Generate traffic with SSH, HTTP, or `ping`.
3. Save screenshots that show:
   filter usage,
   packet list changes,
   packet details,
   packet bytes,
   and at least one filtered workflow.

Before pushing a final version, replace this guide with the real outputs and screenshots from
your own machine or server.
