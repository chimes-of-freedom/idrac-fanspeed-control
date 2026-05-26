# idrac-fanspeed-control

一个简单的 Bash 脚本，用于控制 Dell PowerEdge 服务器的风扇转速。在 host OS 为 Proxmox 9.x 的 Dell PowerEdge R720XD / R730XD 上进行了测试，但应当能在绝大多数 host OS 为 Linux 的 Dell PowerEdge 系列服务器上工作。

## 开始使用

1. 确保 iDRAC 中的 **IPMI Over LAN** 功能已打开。
2. 在 host OS 上安装 `ipmitool` 包。例如在 Proxmox VE 上：`apt install ipmitool`
3. 下载 [fanspeed.sh](https://github.com/chimes-of-freedom/idrac-fanspeed-control/raw/refs/heads/main/fanspeed.sh) 并将其所在的父目录添加到 `PATH`。
4. 现在你可以通过 `fanspeed.sh` 来查看帮助信息。建议将其重命名为 `fanspeed` 使其更像一条命令。

## 用法

```text
root@pve:~# fanspeed

Usage: /usr/local/sbin/fanspeed <speed>

speed:
  0     enable auto mode
  1-100 fan speed percentage
```
