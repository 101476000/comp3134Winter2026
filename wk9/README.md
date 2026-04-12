# WK9

Student ID: 101476000  
Student Name: Carlos Figuera

This week appears to focus on recording all network traffic during a ping test and documenting
what happens in the capture.

Expected text artifact:

- `all_triffic.txt`

Expected screenshots:

- `all_traffic_during_ping_1.png`
- `all_traffic_during_ping_2.png`
- `all_traffic_during_ping_3.png`
- `intense_traffic.png`
- `ping_2_start.png`
- `ping_2_end.png`
- `screenshot ping_1.png`

Suggested workflow on Linux:

```bash
sudo tcpdump -w all_traffic_$(date +%Y%m%d_%H%M).pcap
ping 147.182.144.203
```

What to record in `all_triffic.txt`:

- The exact `tcpdump` command used.
- How many packets were captured.
- The output of `ls -lh` or equivalent showing the capture file size.
- A short explanation of what traffic you expected to see during the ping test.

For the screenshots:

1. Show the capture running.
2. Show the first part of the ping sequence.
3. Show the end of the ping sequence.
4. Show a busier traffic view if your lab asks for an intense-traffic example.

Use real traffic from your own session before treating this week as complete.
