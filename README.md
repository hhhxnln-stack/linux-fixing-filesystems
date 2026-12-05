# linux-fixing-filesystems
Bash script demonstrating ext4 filesystem repair with fsck, debugfs, and superblock recovery.
# Lab: Fixing Filesystems

This repository contains a Bash script for Lab (Fixing Filesystems). 

The script demonstrates the full lifecycle of an ext4 filesystem: creating a partition, formatting it, mounting it, checking it, and simulating a crash to test recovery.

What the script does:
1. Creates an extended and logical partition (`/dev/sdb5`) using `fdisk`.
2. Formats the partition with the `ext4` filesystem using `mkfs`.
3. Mounts the new filesystem to the `/data` directory.
4. Demonstrates that `fsck` refuses to run on a mounted filesystem (to prevent data corruption).
5. Unmounts the filesystem and runs `fsck`, followed by a forced check (`fsck -f`).
6. Uses `debugfs` to change the filesystem state to "not clean", simulating a sudden power loss.
7. Runs `fsck -y` to automatically check and repair the "dirty" filesystem.
8. Uses `dumpe2fs` to locate backup superblocks (needed to recover a filesystem if the primary superblock is damaged).


How  to run:
1. The script must be run on a Linux VM (Ubuntu or Kali) with a **second disk attached** (e.g., `/dev/sdb`).
2. Run as root:
   ```bash
   chmod +x endterm.sh
   sudo ./endterm.sh
