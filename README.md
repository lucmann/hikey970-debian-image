Hikey970 Debian Image
=====================

This is a Debian system image (both eMMC and SDCard) for Hikey970 SBC ONLY

# Download
[Release Page](https://github.com/lucmann/hikey970-debian-image/releases)

# Usage

Write the eMMC image from a booted system on the board (e.g. the SD card
system). Do NOT use `fastboot flash system`: the bootloader's UFS write path
is unreliable on this board and corrupts large files.

```
gzip -dc debian_bookworm_emmc.hikey970.*.img.gz | sudo dd of=/dev/sdd12 bs=4M conv=fsync status=progress
```

Login

```
username: hi
password: hikey970
```

Expend disk (no reboot required)

```
$ resize2fs /dev/sdd12 # max usage of disk
```

# Build from source

Install required

```
apt install android-tools-fsutils qemu-user-static debootstrap
```

```
git clone https://github.com/lucmann/hikey970-debian-image
cd hikey970-debian-image
DISTRO=bookworm ./build.sh

```
