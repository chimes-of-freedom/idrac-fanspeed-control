# idrac-fanspeed-control

[简体中文](README_zh-Hans.md)

A simple bash script used to control fan speed of Dell PowerEdge servers. Tested on Dell PowerEdge R720XD / R730XD with Proxmox 9.x, but should work on most Dell PowerEdge servers with Linux host OS.

## Get Started

1. Ensure **IPMI Over LAN** is enabled in iDRAC.
2. Install `ipmitool` on the host OS. For Proxmox VE: `apt install ipmitool`
3. Download [fanspeed.sh](https://github.com/chimes-of-freedom/idrac-fanspeed-control/raw/refs/heads/main/fanspeed.sh) and add it's parent directory into `PATH`.
4. Now you can run `fanspeed.sh` to see help message. Recommend to rename it to `fanspeed` to work more like a command.

## Usage

```text
root@pve:~# fanspeed

Usage: /usr/local/sbin/fanspeed <speed>

speed:
  0     enable auto mode
  1-100 fan speed percentage
```
