#!/bin/sh
set -e
export LANG=C
export EXEC="/run/current-system/sw/bin"
export PATH="/run/current-system/sw/bin:$PATH"
export GIT="$EXEC/sudo -u me $EXEC/git"
DOMAIN="dbt.corp"
HOST="$($EXEC/hostname)"
PREFIX="$(echo $HOST | cut -c 1-2)"
BRANCH="false"
ROLE="false"
echo "Found prefix: $PREFIX ; Based on hostname: $HOST"
case $PREFIX in
ti | fe | co | op | po | fb | gl)
	BRANCH="office2"
	ROLE="office"
	;;
it | bo)
	BRANCH="main"
	ROLE="$HOST"
	;;
mo)
	BRANCH="main"
	ROLE="monitoring"
	;;
*)
	case ${FORCE-} in
	true)
		echo "### NixOS Autoupdate: FORCE=true UPDATE GENERIC MODE UNLOCKED"
		;;
	office)
		echo "### NixOS Autoupdate: FORCE=office UPDATE CONVERT TO OFFICE CLIENT UNLOCKED NOW!"
		BRANCH="office2"
		ROLE="office"
		;;
	*)
		echo "### NixOS Autoupdate: Host prefix not detected, current hostname: $HOST"
		echo "### NixOS Autoupdate: ERROR EXIT NOW!"
		exit 1
		;;
	esac
	;;
esac
echo "SWITCHING SYSTEM ROLE: $ROLE / BRANCH $BRANCH"
STATE="$($EXEC/host -t txt _autoupdate-$PREFIX.$DOMAIN | cut -c 43-46)"
case $STATE in
true)
	echo "### NixOS Autoupdate: UPDATE NOW: DETECTED: $STATE _autoupdate-$PREFIX.$DOMAIN"
	;;
fals)
	echo "### NixOS Autoupdate: CLEAN EXIT: DETECTED: $STATE _autoupdate-$PREFIX.$DOMAIN "
	exit 0
	;;
*)
	case ${FORCE-} in
	true | office)
		echo "### NixOS Autoupdate: UPDATE NOW: OVERRIDE DNS BLOCK MODE VIA FORCE: $FORCE"
		;;
	*)
		echo "### NixOS Autoupdate: ERROR EXIT NOW: DETECT: $STATE => _autoupdate-$PREFIX.$DOMAIN, FORCE: $FORCE"
		exit 1
		;;
	esac
	;;
esac
case $HOST in
ops*) echo "oooops ... ops SERVER detected, emergency exit gate triggered!" && exit 1 ;;
it240 | it213 | skynet | crush) echo "oooops ... it240/213/skynet/crush detected, exit!" && exit 1 ;;
esac
$EXEC/chown -R me:me /etc/nixos || exit 1
cd /etc/nixos || exit 1
$GIT remote set-url origin 'https://git.dbt.corp/debitor/nixos' || true
$GIT switch $BRANCH || true
if $GIT pull | grep -q 'Already'; then
	echo "### NixOS Autoupdate: SUCCESS FINISH NO BUILD NO CHANGES IN UPSTREAM REPO: $HOST"
else
	echo "### NixOS Autoupdate: START BUILD: FORCE REPO UPDATE: ROLE: $ROLE => BRANCH: $BRANCH => HOST: $HOST"
	export FLAKE="/etc/nixos/#$ROLE"
	$GIT switch $BRANCH || true
	$GIT fetch origin || true
	$GIT reset --hard origin/$BRANCH || true
	$GIT pull --tags --force || true
	$GIT clean --force -d -x || true
	$GIT gc --aggressive --keep-largest || true
	$GIT switch $BRANCH || true
	echo "### NixOS Autoupdate: START NIXOS-REBUILD: ROLE: $ROLE => BRANCH: $BRANCH => HOST: $HOST"
	export FLAKE="/etc/nixos/#$ROLE"
	$EXEC/nixos-rebuild boot --flake $FLAKE || true
	echo "### NixOS Autoupdate: START GC: ROLE: $ROLE => BRANCH: $BRANCH => HOST: $HOST"
	$EXEC/nix-store --gc --quiet
	$EXEC/nix-store --optimise --quiet
	$EXEC/nix-collect-garbage -d
	echo "### NixOS Autoupdate: END BUILD: ROLE: $ROLE => BRANCH: $BRANCH => HOST: $HOST"
fi
