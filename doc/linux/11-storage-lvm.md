# Linux Storage and LVM

## Objective

Learn Linux disk management, partitions, mounting, file systems, and Logical Volume Manager (LVM).

---

# What is Storage Management?

Storage management is the process of managing disks, partitions, and file systems.

---

# Disk Architecture

```
Hard Disk

↓

Partition

↓

Physical Volume (PV)

↓

Volume Group (VG)

↓

Logical Volume (LV)

↓

File System

↓

Mount Point
```

---

# Check Available Disks

```bash
lsblk
```

---

# View Disk Usage

```bash
df -h
```

---

# View Directory Size

```bash
du -sh /home
```

---

# View Block Devices

```bash
blkid
```

---

# Partition Management

Create partitions

```bash
fdisk /dev/sdb
```

Alternative

```bash
parted /dev/sdb
```

---

# File Systems

Common Linux file systems

- ext4
- xfs
- btrfs

Create file system

```bash
mkfs.ext4 /dev/sdb1
```
---

# Mount File System

```bash
mount /dev/sdb1 /data
```

---

# Verify Mount

```bash
mount

df -h
```

---

# Unmount

```bash
umount /data
```

---

# Permanent Mount

Edit

```
/etc/fstab
```

Example

```
/dev/sdb1 /data ext4 defaults 0 0
```

---

# What is LVM?

LVM (Logical Volume Manager) provides flexible storage management.

Benefits

- Resize volumes
- Add new disks
- Extend storage online
- Better disk utilization

---

# LVM Components

## Physical Volume (PV)

Physical disk prepared for LVM.

Create PV

```bash
pvcreate /dev/sdb
```

Display PV

```bash
pvs

pvdisplay
```

---

## Volume Group (VG)

Collection of Physical Volumes.

Create VG

```bash
vgcreate vg_data /dev/sdb
```

View

```bash
vgs

vgdisplay
```

---

## Logical Volume (LV)

Virtual partition created inside VG.

Create LV

```bash
lvcreate -L 5G -n lv_data vg_data
```

Display

```bash
lvs

lvdisplay
```

---

# Format Logical Volume

```bash
mkfs.ext4 /dev/vg_data/lv_data
```

---

# Mount Logical Volume

```bash
mount /dev/vg_data/lv_data /data
```

---

# Extend Logical Volume

Increase size

```bash
lvextend -L +5G /dev/vg_data/lv_data
```

Resize filesystem

For ext4

```bash
resize2fs /dev/vg_data/lv_data
```

For XFS

```bash
xfs_growfs /data
```

---

# Reduce Logical Volume

Reducing volumes requires careful planning and backup.

---

# Swap Space

View swap

```bash
swapon --show
```

Memory usage

```bash
free -h
```

---

# Real World Example

Production application requires 20 GB more storage.

Steps

1. Add new disk.
2. Create Physical Volume.
3. Extend Volume Group.
4. Extend Logical Volume.
5. Resize filesystem.
6. Verify with `df -h`.

No application downtime (depending on filesystem and setup).

---

# Best Practices

- Use LVM for production servers.
- Always back up before resizing.
- Monitor disk usage regularly.
- Keep `/etc/fstab` updated.
- Use UUIDs in `/etc/fstab` when possible.

---

# Common Mistakes

❌ Forgetting to resize the filesystem after extending the logical volume.

❌ Editing `/etc/fstab` incorrectly.

❌ Removing disks before migrating data.

---

# Interview Questions

1. What is LVM?
2. Difference between PV, VG and LV?
3. What is a mount point?
4. Difference between `df` and `du`?
5. How do you permanently mount a filesystem?
6. What is `/etc/fstab`?
7. Difference between ext4 and XFS?
8. How do you extend an LVM?
9. What is swap space?
10. How do you check mounted file systems?

---

# Hands-on Lab

- Add a new virtual disk.
- Create a partition.
- Create a Physical Volume.
- Create a Volume Group.
- Create a Logical Volume.
- Format the logical volume.
- Mount it under `/data`.
- Extend the logical volume by 2 GB.
- Verify the new size.