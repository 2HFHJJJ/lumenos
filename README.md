# Lumen OS 0.2 (64-bit Intel/AMD, untested)

## Install without Linux or Docker
1. On GitHub, make a free account and a new public repository.
2. Upload everything in this folder, including `.github`
   (hidden on a Mac: press Cmd+Shift+Period to see it).
3. Open the Actions tab, wait for the green check, download `lumen-os`.
4. Unzip it and write the ISO to a USB stick with balenaEtcher.
5. Boot from the stick, click the Install icon in the dock, stay online.
   Back up first: installing can erase disks.

Try it in a virtual machine (4 GB RAM) first. Local build: `sh build.sh`.

## Windows, Mac and viruses
Double-click an .exe, .msi, .dmg or .pkg. It is virus-checked, then Lumen
offers to set up what it needs. Install Lumen to disk before doing this.
Mac support is experimental. Scans need well over 1 GB of free memory.

## Security
Firewall, AppArmor, automatic security updates and kernel hardening are on.
When installing, tick "Encrypt system" and use a long password.
Settings > Security: fingerprint, face unlock (optional add-on), password.
Fingerprint and face need supported hardware.
