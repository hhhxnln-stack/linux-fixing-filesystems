#!/bin/bash
#
# Lab: Fixing Filesystems — Steps
# Run as root with disk /dev/sdb attached
#

LOG="/root/lab23_steps14-25.log"
exec > >(tee -a "$LOG") 2>&1

whoami
ls
echo "---------LAB: STEPS 14-25--------"
echo "Date: $(date)"
echo ""

if [ -b /dev/sdb5 ]; then
    echo "/dev/sdb5 already exists"
    fdisk -l /dev/sdb
else
    printf 'p\nn\ne\n1\n\n\np\nn\n\n\n+200M\np\nw\n' | fdisk /dev/sdb
fi
ls /dev/sd*
ln -s /dev/sdb5 /tmp/sdb5-link
ls -l /tmp/sdb5-link
echo ""

echo "---- system state before reboot -----"
free -h
lsmod | head -10   
modinfo ext4 | head -5
modprobe -n -v ext4
echo "Run reboot manually, then run this script again."
# reboot
echo ""

head /etc/fstab
ls /dev/sd*
echo ""

mkfs -t ext4 /dev/sdb5
echo ""

mkdir -p /data
mount /dev/sdb5 /data
mount
echo ""

fsck /dev/sdb5 || echo ">>> fsck refused: filesystem is mounted"
echo ""

umount /dev/sdb5
fsck -y /dev/sdb5
echo ""

fsck -y -f /dev/sdb5
echo ""

debugfs -w -R "ssv state 0" /dev/sdb5
echo ""

fsck -y /dev/sdb5
echo ""

dumpe2fs /dev/sdb5 2>/dev/null | grep superblock
echo ""

echo "COMPLETE"
echo "Log: $LOG"
