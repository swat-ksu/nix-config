# swat-nix

Testing grounds...

## Install

Make a new [age](https://github.com/filosottile/age) key to get copied over to the new machine.

> `nix shell nixpkgs#age nixpkgs#sops` or install age and sops using your package manager.

```bash
files=$(mktemp -d)

mkdir -p "$files/var/lib/sops-nix"

key="$files/var/lib/sops-nix/key.txt"
age-keygen -o "$key"
```

Add the new machine's generated public key to `.sops.yaml`. Update the encryption keys and verify decryption with the new key works.

```bash
sops updatekeys secrets/secrets.yaml

SOPS_AGE_KEY_FILE="$key" sops decrypt secrets/secrets.yaml > /dev/null && echo "Decryption worked!"
```

Install NixOS!

```bash
nix run github:nix-community/nixos-anywhere -- \
    --generate-hardware-config nixos-generate-config nixos/hardware-configuration.nix \
    --extra-files "$files" \
    --flake ".#swat" \
    --target-host "<user>@<ip address>"

rm -rf -- "$files"
```

## References

- Nix Starter Config: https://github.com/Misterio77/nix-starter-configs
- NixOS & Flakes Book: https://nixos-and-flakes.thiscute.world/
- NixOS Package Search: https://search.nixos.org/packages
- NixOS Option Search: https://search.nixos.org/options
