#!/bin/bash

if [[ ! -d "/etc/pve" ]]; then
  echo "Nicht Proxmox"
  exit 0
fi

# Subscription
printf "\nGetting PVE Subscription status\n"
pvesubscription get

# Network
printf "\nListing available network interfaces...\n"
lshw -c network -businfo

printf "\nListing configured IP addresses...\n"
ip addr show

# Hard Drives
printf "\nListing hard drives and serial numbers...\n"
lsblk --nodeps -o name,serial,size

printf "\nListing drive bays and mount points...\n"
ls -la /dev/disk/by-path/*0

# Storage
printf "\nListing zfs pools...\n"
zpool status

printf "\nListing Proxmox Storages...\n"
pvesm status

# chrony
printf "\nAttempting Chrony Step...\n"
chronyc makestep

# VMs/Containers
printf "\nListing Configured VMs...\n"
qm list
