
# Network Setup

## Objective

Configure a stable network environment for Ubuntu Server
with internet access and secure remote administration.

## Lab Environment

- Hypervisor: Microsoft Hyper-V
- Host: Windows 11
- Guest: Ubuntu Server 26.04.1 LTS

## Network Architecture

| Interface | Configuration | Purpose |
|-----------|---------------|---------|
| eth0 | DHCP | Internet access |
| eth1 | Static IP | Local administration |

### Internal Network

- Virtual Switch: Linux-Lab-Switch
- Switch Type: Internal
- Windows Host: 192.168.100.1/24
- Ubuntu Server: 192.168.100.10/24

## Implementation

1. Created an internal Hyper-V virtual switch.
2. Added a second network adapter to Ubuntu Server.
3. Configured a static IP address on the Windows host.
4. Created a Netplan configuration for eth1.
5. Set the configuration file permissions to 600.
6. Validated the configuration using netplan generate.
7. Applied and confirmed the configuration using netplan try.

## Configuration File

[Netplan configuration](../configs/01-lab-network.yaml)

No default gateway or DNS server is configured on eth1.
Internet access remains available through eth0.

## Validation

The following tests were completed successfully:

- Network interface verification using ip -br a
- SSH connection from Windows to Ubuntu
- Internet connectivity using ping 8.8.8.8
- DNS resolution using ping google.com
- HTTP access to Nginx from the Windows host

## Result

The Ubuntu Server is accessible through a static IP address
while maintaining internet connectivity through DHCP.

Status: Implemented and tested successfully.

Author: Rim Muallem

