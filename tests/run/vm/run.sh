#!/bin/sh
# run.sh KERNEL INIT MKCPIO BINARY: runs a static aarch64 Linux binary in a
# qemu virtual machine. The machine boots KERNEL with an initramfs of two
# files: INIT (init.c) and the binary. Prints what the binary prints and
# exits with its status.
set -e
kernel=$1 init=$2 mkcpio=$3 binary=$4
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT

python3 "$mkcpio" "$dir/initrd" init="$init" test="$binary"

accel="-accel tcg -cpu max"
case "$(uname -sm)" in
"Darwin arm64") accel="-accel hvf -cpu host" ;;
"Linux aarch64") [ -w /dev/kvm ] && accel="-accel kvm -cpu host" ;;
esac

qemu-system-aarch64 -M virt $accel -m 256 -nographic -no-reboot \
    -kernel "$kernel" -initrd "$dir/initrd" \
    -append "console=ttyAMA0 quiet loglevel=0 rdinit=/init panic=-1" \
    </dev/null >"$dir/out" 2>"$dir/err" || { cat "$dir/err" >&2; exit 125; }

# The console ends lines with CR LF; init.c prints the status last.
tr -d '\r' <"$dir/out" >"$dir/text"
status=$(sed -n 's/^\[objex exit \([0-9]*\)\]$/\1/p' "$dir/text" | tail -1)
if [ -z "$status" ]; then
    cat "$dir/text"
    echo "run.sh: the machine gave no exit status" >&2
    exit 125
fi
# Everything before the blank line and the status line.
sed -e '/^\[objex exit [0-9]*\]$/d' "$dir/text" | sed -e '$d'
exit "$status"
