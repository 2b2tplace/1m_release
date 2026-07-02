#!/usr/bin/env bash

usage() {
    cat <<EOF
Usage: $0 [-r </path/to/ring-mount>] [-t </path/to/wdl-mount>]
Options:
  -r </path/to/ring-mount>  Mount point for individual rings (default: /mnt/ring)
  -t </path/to/wdl-mount>   Mount point for the final merged directory (default: /mnt/wdl)
  -h                        Show this help message
EOF
    exit 1
}

RING_MOUNT="/mnt/ring"
MNT="/mnt/wdl"

while getopts "r:t:h" opt; do
    case "$opt" in
        r) RING_MOUNT="$OPTARG" ;;
        t) MNT="$OPTARG" ;;
        h) usage ;;
        *) usage ;;
    esac
done

umount "$MNT" 2>/dev/null
for d in "$RING_MOUNT/"*; do
    umount "$d" 2>/dev/null
done
