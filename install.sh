#!/bin/sh
# Installs the cutpro command: curl -fsSL https://raw.githubusercontent.com/getcutpro/cli/main/install.sh | sh
# CUTPRO_INSTALL sets the folder and CUTPRO_VERSION a release, such as v0.1.0.
set -eu

fail() {
	echo "$1" >&2
	exit 1
}

main() {
	system=$(uname -s)
	machine=$(uname -m)
	case "$system" in
	Linux) system=linux ;;
	Darwin) system=darwin ;;
	*) fail "No build for $system. With Node.js: npm install -g https://github.com/getcutpro/cli/releases/latest/download/cutpro.tgz" ;;
	esac
	case "$machine" in
	x86_64 | amd64) machine=x64 ;;
	arm64 | aarch64) machine=arm64 ;;
	*) fail "No build for $machine. With Node.js: npm install -g https://github.com/getcutpro/cli/releases/latest/download/cutpro.tgz" ;;
	esac
	# A shell translated by Rosetta says it runs on Intel.
	if [ "$system" = darwin ] && [ "$(sysctl -n sysctl.proc_translated 2>/dev/null || true)" = 1 ]; then machine=arm64; fi
	if [ "$system" = linux ] && ls /lib/ld-musl-* >/dev/null 2>&1; then
		fail "No build for Alpine. With Node.js: npm install -g https://github.com/getcutpro/cli/releases/latest/download/cutpro.tgz"
	fi

	releases=https://github.com/getcutpro/cli/releases
	if [ -n "${CUTPRO_VERSION:-}" ]; then from="$releases/download/$CUTPRO_VERSION"; else from="$releases/latest/download"; fi
	folder=${CUTPRO_INSTALL:-$HOME/.local/bin}
	name="cutpro-$system-$machine.tar.gz"

	work=$(mktemp -d)
	trap 'rm -rf "$work"' EXIT
	curl -fsSL --proto '=https' -o "$work/$name" "$from/$name" || fail "Could not download $from/$name"
	curl -fsSL --proto '=https' -o "$work/SHA256SUMS" "$from/SHA256SUMS" || fail "Could not download $from/SHA256SUMS"
	expected=$(awk -v name="$name" '$2 == name { print $1 }' "$work/SHA256SUMS")
	if command -v sha256sum >/dev/null 2>&1; then actual=$(sha256sum "$work/$name"); else actual=$(shasum -a 256 "$work/$name"); fi
	[ -n "$expected" ] && [ "$expected" = "${actual%% *}" ] || fail "The download does not match its checksum. Nothing was installed"

	tar -xzf "$work/$name" -C "$work"
	mkdir -p "$folder"
	chmod 755 "$work/cutpro"
	mv -f "$work/cutpro" "$folder/cutpro"
	echo "cutpro $("$folder/cutpro" --version) is in $folder"
	case ":$PATH:" in
	*":$folder:"*) echo "Start with: cutpro login" ;;
	*) echo "Add it to your PATH, then run cutpro login: export PATH=\"$folder:\$PATH\"" ;;
	esac
}

main
